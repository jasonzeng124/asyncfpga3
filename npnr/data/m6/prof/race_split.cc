// race_split DIR N -- M6: where race_cli check's time goes on one round dir (arcs.tsv read, routed.json parse,
// Route of the doc, race_find with its race_mc runs); links the race library's objects (flow build)
#include <chrono>
#include <cstdio>
#include "race.h"
using namespace rulec;
using namespace rulec::race;
static double now() { return std::chrono::duration<double>(std::chrono::steady_clock::now().time_since_epoch()).count(); }
int main(int argc, char **argv)
{
    std::string D = argv[1];
    long long n = argc > 2 ? atoll(argv[2]) : 20000;
    double t0 = now();
    auto arcs = ArcTable::read(D + "/arcs.tsv");
    double t1 = now();
    JVal doc = json_parse(read_file(D + "/routed.json"));
    double t2 = now();
    auto route = Route::of(doc);
    double t3 = now();
    FindResult fr = race_find(*arcs, *route, D + "/specs", n);
    double t4 = now();
    printf("%s: arcs.tsv read %.3f s, routed.json parse %.3f s, Route::of %.3f s, race_find (%zu races, N %lld) %.3f s\n",
           D.c_str(), t1 - t0, t2 - t1, t3 - t2, fr.races.size(), n, t4 - t3);
}
