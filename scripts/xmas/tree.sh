read -r -d '' xmas_tree <<-'EOF'
	                              🢑
	                             <+>
	                              v
	                             / \
	                            /  @\
	                           / 0   \
	                          /    0  \
	                         (`'--:o._@;
	                        /`;--.,__ `')
	                       / ñ 0   @    \
	                      /   0   0  @   \
	                     (`'--._@ ;o %'() \
	                     /`;--._`''--._O'@ ;
	                    /ñ1*,()ñ`;-.,_ `""`)
	                   (`""--.,_0 +% @'  ()\
	                  /-.,_    ``''--....-'`)
	                 /      @   ñ0    @      \
	                 `"="==""==,,,.,="=="==="`
	                           [***]
	                           [***]
	                      |.....-----.___|
EOF

read -r -d '' message <<-'EOF'
	  ,_ _                                              
	 /| | |  _  ,_   ,_          (\  /          _,   ,  
	  | | | |/ /  | /  | |  |      ><   /|/|/| / |  / \_
	  | | |_/_/   |/   |/ \/|/   _/  \_/ | | |_|/|_/ \/ 
	  _,                   (| 
EOF

declare -A xmas_font

xmas_font[q]=$'      \n  _,  \n / |  \n \\/|_/\n   |) '
xmas_font[w]=$'         \n         \n |  |  |_\n  \\/ \\/  \n         '
xmas_font[e]=$'    \n  _ \n |/ \n |_/\n    '
xmas_font[r]=$'      \n  ,_  \n /  | \n    |/\n      '
xmas_font[t]=$'     \n _|_ \n  |  \n  |_/\n     '
xmas_font[y]=$'      \n      \n |  | \n  \\/|/\n   (| '
xmas_font[u]=$'       \n       \n |  |  \n  \\/|_/\n       '
xmas_font[i]=$'   \n o \n | \n |/\n   '
xmas_font[o]=$'     \n  _  \n / \\_\n \\_/ \n     '
xmas_font[p]=$'      \n      \n  |/\\_\n  |_/ \n (|   '
xmas_font[a]=$'      \n  _,  \n / |  \n \\/|_/\n      '
xmas_font[s]=$'     \n  ,  \n / \\_\n  \\/ \n     '
xmas_font[d]=$'      \n  _|  \n / |  \n \\/|_/\n      '
xmas_font[f]=$'    \n |\\ \n |/ \n |_/\n |) '
xmas_font[g]=$'     \n  _, \n / | \n \\/|/\n  (| '
xmas_font[h]=$'      \n |)   \n |/\\  \n |  |/\n      '
xmas_font[j]=$'    \n  o \n  | \n  |/\n (| '
xmas_font[k]=$'     \n |)  \n |/) \n | \\/\n     '
xmas_font[l]=$'    \n |\\ \n |/ \n |_/\n    '
xmas_font['ñ']=$'  /\\/  \n       \n /|/|  \n  | |_/\n       '
xmas_font[z]=$'      \n  __  \n / / _\n  /_/ \n   (| '
xmas_font[x]=$'     \n     \n /\\/ \n  /\\/\n     '
xmas_font[c]=$'     \n  _  \n /   \n \\__/\n     '
xmas_font[v]=$'      \n      \n |  |_\n  \\/  \n      '
xmas_font[b]=$'     \n |)  \n |/\\_\n  \\/ \n     '
xmas_font[n]=$'       \n       \n /|/|  \n  | |_/\n       '
xmas_font[m]=$'         \n         \n /|/|/|  \n  | | |_/\n         '

xmas_font[Q]=$'   __    \n  /__\\   \n |/  \\|  \n  \\__/\\_/\n         '
xmas_font[W]=$'           \n (|  |  |_/\n  |  |  |  \n   \\/ \\/   \n           '
xmas_font[E]=$'  __  \n / () \n >-   \n \\___/\n      '
xmas_font[R]=$'  , _  \n /|/ \\ \n  |__/ \n  | \\_/\n       '
xmas_font[T]=$'  _____\n () |  \n    |  \n  (/   \n       '
xmas_font[Y]=$'       \n (|  | \n  |  | \n   \\/|/\n    (| '
xmas_font[U]=$'         \n (|   |  \n  |   |  \n   \\_/\\_/\n         '
xmas_font[I]=$'      \n   |\\ \n _ |/ \n \\_/\\/\n      '
xmas_font[O]=$'   __  \n  /\\_\\/\n |    |\n  \\__/ \n       '
xmas_font[P]=$'  , _ \n /|/ \\\n  |__/\n  |   \n      '
xmas_font[A]=$'   __,  \n  /  |  \n |   |  \n  \\_/\\_/\n        '
xmas_font[S]=$'     \n  () \n  /\\ \n /(_)\n     '
xmas_font[D]=$'  ___  \n (|  \\ \n  |   |\n (\\__/ \n       '
xmas_font[F]=$'  _____\n () |_ \n   /| |\n  (/   \n       '
xmas_font[G]=$'      \n  () |\n  /\\/|\n /(_/ \n      '
xmas_font[H]=$'  ,    \n /|  | \n  |--| \n  |  |)\n       '
xmas_font[J]=$'     \n  /| \n | | \n  \\|/\n  (| '
xmas_font[K]=$'  ,  , \n /|_/  \n  |\\   \n  | \\_/\n       '
xmas_font[L]=$'       \n \\_|)  \n   |   \n  (\\__/\n       '
xmas_font[Z]=$'  _  \n / ) \n  /  \n /__/\n  (| '
xmas_font[X]=$'        \n (\\  /  \n   ><   \n _/  \\_/\n        '
xmas_font[C]=$'   __  \n  / () \n |     \n  \\___/\n       '
xmas_font[V]=$'        \n (|  |_/\n  |  |  \n   \\/   \n        '
xmas_font[B]=$'  , _ \n /|/_)\n  |  \\\n  |(_/\n      '
xmas_font[N]=$'  ,     \n /|/\\   \n  |  |  \n  |  |_/\n        '
xmas_font[M]=$'  ,_ _   \n /| | |  \n  | | |  \n  | | |_/\n         '

xmas_font[0]=$'   _  \n  / \\ \n |   |\n  \\_/ \n      '
xmas_font[1]=$'  ,\n /|\n  |\n  |\n   '
xmas_font[2]=$'  _ \n / )\n  / \n /__\n    '
xmas_font[3]=$' ____\n  __/\n    \\\n \\__/\n     '
xmas_font[4]=$'      \n |  | \n |__|_\n    | \n      '
xmas_font[5]=$'  ___\n |__ \n    \\\n \\__/\n     '
xmas_font[6]=$'   _ \n  /_ \n |/ \\\n  \\_/\n     '
xmas_font[7]=$' ____\n    /\n   / \n  /  \n     '
xmas_font[8]=$'  __ \n (__)\n /  \\\n \\__/\n     '
xmas_font[9]=$'  __ \n /  |\n \\_/|\n    |\n     '

xmas_font['.']=$'  \n  \n  \n o\n  '
xmas_font['_']=$'     \n     \n     \n     \n ____'
xmas_font['-']=$'     \n     \n ----\n     \n     '
xmas_font['$']=$'      \n  |_|_\n (|_| \n _|_|)\n  | | '
