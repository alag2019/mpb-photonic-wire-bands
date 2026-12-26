; Photonic wire: strip waveguide with one row of holes, period 1 along x (MPB).
(define-param eps-clad 1.0)
(define-param eps-core 12.0)
(define-param rc 0.25)              ; hole radius / a
(define-param width 1.0)
(define-param thick 0.4)
(define-param py 4)                 ; padding
(define-param pz 4)
(define-param nki 10)
(set! geometry-lattice (make lattice (size 1 (+ width py) (+ thick pz))))
(set! default-material (make dielectric (epsilon eps-clad)))
(set! geometry (list
  (make block (size 1 width thick) (center 0 0 0) (material (make dielectric (epsilon eps-core))))
  (make cylinder (center 0 0 0) (radius rc) (height thick) (material (make dielectric (epsilon eps-clad))))))
(set! k-points (interpolate nki (list (vector3 0 0 0) (vector3 0.5 0 0))))
(set-param! resolution 32)
(set-param! num-bands 10)
(run display-yparities display-zparities)
