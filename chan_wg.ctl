; Modes of a uniform rectangular strip waveguide (MPB). Lengths in units of a.
; Guided modes lie below the light line: frequency < kmag / n_clad.
(define-param w (/ 0.5 0.3))        ; width  0.50 um for a = 0.30 um
(define-param h (/ 0.22 0.3))       ; height 0.22 um
(define-param n-core 3.45)
(define-param n-clad 1.45)
(define-param sc-y 6)               ; supercell
(define-param sc-z 5)
(set! geometry-lattice (make lattice (size no-size sc-y sc-z)))
(set! default-material (make dielectric (index n-clad)))
(set! geometry (list (make block (size infinity w h) (center 0 0 0) (material (make dielectric (index n-core))))))
(define-param num-k 9)
(define-param k-min 0.1)
(define-param k-max 0.5)
(set! k-points (interpolate num-k (list (vector3 k-min) (vector3 k-max))))
(set-param! resolution 32)
(set-param! num-bands 4)
(run display-yparities display-zparities)
