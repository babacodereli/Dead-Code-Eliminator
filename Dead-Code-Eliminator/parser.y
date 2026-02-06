%{
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>
#include <cstring>

using namespace std;

extern int yylex();
void yyerror(const char *s);

vector<string> canliDegiskenler; 
vector<string> sagTarafDegiskenleri;

bool degiskenCanliMi(string isim) {
    for (size_t i = 0; i < canliDegiskenler.size(); i++) {
        if (canliDegiskenler[i] == isim) {
            return true;
        }
    }
    return false;
}

void canliEkle(string isim) {
    if (!degiskenCanliMi(isim)) {
        canliDegiskenler.push_back(isim);
    }
}

void canliSil(string isim) {
    for (size_t i = 0; i < canliDegiskenler.size(); i++) {
        if (canliDegiskenler[i] == isim) {
            canliDegiskenler.erase(canliDegiskenler.begin() + i);
            break; 
        }
    }
}

void satirIsle(char* hedef, char* ifade) {
    string h(hedef);
    
    if (degiskenCanliMi(h)) {
        cout << h << "=" << ifade << ";" << endl;
        
        canliSil(h);
        
        for (size_t i = 0; i < sagTarafDegiskenleri.size(); i++) {
            canliEkle(sagTarafDegiskenleri[i]);
        }
    }
    sagTarafDegiskenleri.clear();
}

void sagTarafaEkle(char* val) {
    if (val[0] >= 'A' && val[0] <= 'z') { 
        sagTarafDegiskenleri.push_back(string(val));
    }
}

%}

%union {
    char* sVal;
}

%token <sVal> T_ID T_SAYI T_ISLEM
%token T_ESIT T_SOL_PAR T_SAG_PAR T_VIRGUL T_YENI_SATIR T_NOK_VIRGUL

%type <sVal> ifade bilesen

%%

program:
    baslangic_listesi komutlar
    ;

baslangic_listesi:
    T_SOL_PAR degiskenler T_SAG_PAR {
        cout << "{";
        for(size_t i = 0; i < canliDegiskenler.size(); i++) {
            if(i > 0) cout << ", ";
            cout << canliDegiskenler[i];
        }
        cout << "}" << endl;
    }
    ;

degiskenler:
    degiskenler T_VIRGUL T_ID { canliEkle(string($3)); }
    | T_ID { canliEkle(string($1)); }
    ;

komutlar:
    komutlar komut
    | komut
    ;

komut:
    T_ID T_ESIT ifade opsiyonel_noktavirgul T_YENI_SATIR {
        satirIsle($1, $3);
    }
    | T_YENI_SATIR { 
        sagTarafDegiskenleri.clear(); 
    }
    ;

opsiyonel_noktavirgul: T_NOK_VIRGUL | ;

ifade:
    bilesen T_ISLEM bilesen {
        string s = string($1) + string($2) + string($3);
        $$ = strdup(s.c_str());
    }
    | bilesen {
        $$ = $1;
    }
    ;

bilesen:
    T_ID {
        sagTarafaEkle($1);
        $$ = $1;
    }
    | T_SAYI {
        $$ = $1;
    }
    ;

%%

int main() {
    yyparse();
    return 0;
}

void yyerror(const char *s) {
}
