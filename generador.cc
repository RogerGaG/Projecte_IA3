#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <utility>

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
        if (p < minp)
            p = minp;
        if (dist01(gen) < p)
            dif++;
        else break;
    }

    int final = inici + dif;
    if (final > 30)
        final = 30;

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

    string ficher = "prueba" + to_string(num_proba) + ".pddl";
    ofstream out(ficher);

    out << "(define (problem prueba-hotel-" << num_proba << ")" << endl;
    out << "  (:domain hotel)" << endl << endl;
    out << "  (:objects" << endl;

    out << "    ";
    for(int i = 1; i <= habitacions; i++)
    {
        out << "h" << i << " ";
    }
    out << "- habitacio" << endl;

    out << "    ";
    for(int i = 1; i <= reserves; i++)
    {
        out << "r" << i << " ";
    }
    out << "- reserva" << endl;

    out << "    ";
    for(int i = 1; i <= 30; i++)
    {
        out << "d" << i << " ";
    }
    out << "- dia" << endl;
    out << "  )" << endl << endl;

    out << "  (:init" << endl;

    for (int i = 1; i <= 30; i++)
        out << "    (= (val-dia d" << i << ") " << i << ")" << endl;

    out << endl;

    for (int i = 1; i <= habitacions; i++)
        out << "    (= (capacitat h" << i << ") " << dist_1_4(gen) << ")" << endl;

    out << endl;

    for (int i = 1; i <= reserves; i++)
        out << "    (= (num_persona r" << i << ") " << dist_1_4(gen) << ")" << endl;

    out << endl;

    for (int i = 1; i <= reserves; i++) {
        pair<int,int> dies = genera_inici_final(gen);
        out << "    (= (inici r" << i << ") " << dies.first
            << ")  (= (final r" << i << ") " << dies.second << ")" << endl;
    }

    out << endl;

    out << "    (= (cost-total) 0)" << endl;

    out << "  )" << endl << endl;

    out << "  (:goal" << endl;
    out << "    (and" << endl;
    for (int i = 1; i <= reserves; i++)
        out << "      (servida r" << i << ")" << endl;
    out << "    )" << endl;
    out << "  )" << endl;

    out << "  (:metric minimize (cost-total))" << endl;

    out << ")" << endl;

    out.close();

    cout << "Creat ficher de proba: " << ficher << endl;
    return 0;
}
