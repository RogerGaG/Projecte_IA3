#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <utility>
#include <vector>
#include <algorithm>
#include <cmath>
#include <set>

using namespace std;

static pair<int,int> genera_inici_final(mt19937& gen)
{
    uniform_int_distribution<int> dist_inici(1, 30);
    uniform_real_distribution<double> dist01(0.0, 1.0);

    int inici = dist_inici(gen);
    int dif = 0;

    const double base = 0.9;
    const double decay = 0.98;
    const double minp = 0.3;

    while (inici + dif < 30) {
        double p = base * pow(decay, dif);
        if (p < minp) p = minp;
        if (p > 1.0) p = 1.0;
        if (dist01(gen) < p) dif++;
        else break;
    }

    int final = inici + dif;
    if (final > 30) final = 30;

    return {inici, final};
}

int main(int argc, char* argv[])
{
    if (argc < 4) {
        cerr << "Us: ./generador <num_proba> <num_habitacions> <num_reserves>" << endl;
        return 1;
    }

    int num_proba = stoi(argv[1]);
    int habitacions = stoi(argv[2]);
    int reserves = stoi(argv[3]);

    random_device rd;
    mt19937 gen(rd());
    uniform_int_distribution<int> dist_1_4(1, 4);

    vector<int> cap(habitacions + 1);
    vector<vector<int>> per_cap(5);

    for (int i = 1; i <= habitacions; i++) {
        cap[i] = dist_1_4(gen);
        per_cap[cap[i]].push_back(i);
    }

    for (int c = 1; c <= 4; c++)
        sort(per_cap[c].begin(), per_cap[c].end());

    vector<int> np(reserves + 1);
    vector<pair<int,int>> dies(reserves + 1);
    set<int> dies_usats;

    for (int i = 1; i <= reserves; i++) {
        np[i] = dist_1_4(gen);
        dies[i] = genera_inici_final(gen);
        dies_usats.insert(dies[i].first);
        dies_usats.insert(dies[i].second);
    }

    vector<int> dies_list(dies_usats.begin(), dies_usats.end());

    string ficher = "prueba" + to_string(num_proba) + ".pddl";
    ofstream out(ficher);

    out << "(define (problem prueba-hotel-" << num_proba << ")" << endl;
    out << "  (:domain hotel)" << endl << endl;

    out << "  (:objects" << endl;
    out << "    ";
    for (int i = 1; i <= habitacions; i++) {
        out << "h" << i;
        if (i < habitacions) out << " ";
        else out << " - habitacio" << endl;
    }
    out << "    ";
    for (int i = 1; i <= reserves; i++) {
        out << "r" << i;
        if (i < reserves) out << " ";
        else out << " - reserva" << endl;
    }
    out << "    ";
    for (size_t i = 0; i < dies_list.size(); i++) {
        out << "d" << dies_list[i];
        if (i + 1 < dies_list.size()) out << " ";
        else out << " - dia" << endl;
    }
    out << "  )" << endl << endl;

    out << "  (:init" << endl;
    out << "    ";
    for (size_t i = 0; i < dies_list.size(); i++) {
        int d = dies_list[i];
        out << "(= (val-dia d" << d << ") " << d << ")";
        if ((i + 1) % 5 == 0 || i + 1 == dies_list.size()) out << endl;
        else out << " ";
    }
    out << endl;

    for (int c = 1; c <= 4; c++) {
        if (per_cap[c].empty()) continue;

        int first = per_cap[c][0];
        out << "    (= (capacitat h" << first << ") " << c << ") (primera-de-su-tipo h" << first << ")";
        if (per_cap[c].size() >= 2)
            out << " (seguent h" << first << " h" << per_cap[c][1] << ")";
        out << endl;

        for (size_t k = 1; k < per_cap[c].size(); k++) {
            int h = per_cap[c][k];
            out << "    (= (capacitat h" << h << ") " << c << ")";
            if (k + 1 < per_cap[c].size())
                out << " (seguent h" << h << " h" << per_cap[c][k + 1] << ")";
            out << endl;
        }
        out << endl;
    }

    for (int i = 1; i <= reserves; i++) {
        out << "    (= (num_persona r" << i << ") " << np[i]
            << ") (= (inici r" << i << ") " << dies[i].first
            << ") (= (final r" << i << ") " << dies[i].second << ")" << endl;
    }

    out << endl;
    out << "    (= (cost-total) 0)" << endl;
    out << "  )" << endl << endl;

    out << "  (:goal" << endl;
    out << "    (and" << endl;
    out << "      ";
    for (int i = 1; i <= reserves; i++) {
        out << "(servida r" << i << ")";
        if (i % 5 == 0 && i != reserves) out << endl << "      ";
        else if (i != reserves) out << " ";
    }
    out << endl;
    out << "    )" << endl;
    out << "  )" << endl;
    out << "  (:metric minimize (cost-total))" << endl;
    out << ")" << endl;

    out.close();

    cout << "Creat ficher de proba: " << ficher << endl;
    return 0;
}
