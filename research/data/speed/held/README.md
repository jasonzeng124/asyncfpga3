# Held patches (not applied)

Rule (journal 12-22): no generator change lands until gensuite_a / b / c / v are all "submitted". The four parts check
out HEAD when they are submitted, and all four must test the same generator (9ec2733f40's).

- gen_s6.patch (md5 9203e379; made against 9ec2733f40, also applies at b9653d2c1d): generator stage 6. The x DONE/HANG merge
  ("@ANE") is now modelled. RAMB18 port B becomes the default (GENSIM_PORTB is removed). Combinational BCASC, and z
  through a mux with an x select (with a refusal for every other z source). The evidence is inside the patch
  (research/data/speed/gen/stage6/), and the helper's working state is in gen_s6_STATE.txt. Census, ours side: 139
  -> 175 accepted, 0 refused. Dynamatic side: 171 accepted, 4 refused (image_resize x2 s1-s4, the WRAP38_PORTB host).
  Not shown: the annotation gate, Dynamatic's port B host, and routes_x.tsv beyond the routes checked.
  Lands in its own commit once gensuite_a AND gensuite_v are both submitted (M3 needs only gensuite_v).
