#ifndef NS_SEARCH_NS_SEARCH_H
#define NS_SEARCH_NS_SEARCH_H
typedef int in_int_t;
/// Malardalen ns.c foo(): answer[i][j][k][l] + keys[i][j][k][l] at the first (row-major) keys[...] == x, else -1.
int ns_search(int x, int keys[5][5][5][5], int answer[5][5][5][5]);
#endif
