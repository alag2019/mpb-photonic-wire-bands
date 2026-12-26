; Strip with holy cylinders. 
; The cylinders are periodic in x direction
; The axis of cylinder is along z direction
; -------------------------------------------------------------------------
(define-param epsb 1.00);
(define-param epsa 12.0);
(define-param rc 0.25) ; radius of the hole
(define-param width 1.0) ; width of the strip (in y direction)
(define-param thick 0.4) ; thickness of the strip (in z direction)
(define-param pz 4);
(define-param py 4);
(define-param sz (+ thick pz));
(define-param sy (+ width py));


(define Gamma (vector3 0 0 0))
(define X (vector3 0.5 0 0))
(define-param nki  10) ; number of k points to interpolate
(set! k-points (interpolate nki (list Gamma X)))

(define slabmaterial (make dielectric (epsilon epsa)))
(set! default-material (make dielectric (epsilon epsb)))


(set! geometry-lattice (make lattice (size 1 sy sz))) ; 
(set! geometry
      (list
       ( make block (size 1 width thick) (center 0 0 0) (material slabmaterial))
       ( make cylinder (material air) (radius rc) (center 0) (height thick)    )
      )
)
(set-param! resolution (vector3 32 32 16))
(set-param! num-bands 10)


(begin-time
 "total time for both TE and TM bands: "
 (run)
;(run-te-yodd  )
;(run-te-yeven  )
;(run-tm-yodd  )
;(run-tm-yeven  )

)

(display-eigensolver-stats)



