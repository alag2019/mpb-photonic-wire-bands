[w,k,m] = read_mpb('stored_strip_holes_2021.dat'); assert(size(w,1) == 10 && abs(m(2)-0.0454545) < 1e-9 && abs(w(1,2)-0.0444463) < 1e-9 && k(end,1) == 0.5,'stored data');
k = linspace(0.1,0.5,41); [n,g,l] = guided_modes([k/3; k/1.2],k,1.45,0.3); assert(max(abs(n(1,:)-3)) < 1e-12 && max(abs(g(1,:)-3)) < 1e-9 && all(isnan(n(2,:))) && abs(l(1,1)-9) < 1e-12,'indices');
for f = {'chan_wg.ctl','strip_holes.ctl'}, t = regexprep(fileread(f{1}),';[^\n]*',''); assert(sum(t == '(') == sum(t == ')'),'parentheses %s',f{1}); end, disp('PASS mpb-photonic-wire-bands');
