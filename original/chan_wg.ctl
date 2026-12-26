; Compute modes of a rectangular Si strip waveguide on top of oxide. 
; Note that you should only pay attention, here, to the guided modes,
; which are the modes whose frequency falls under the light line --
; that is, frequency < beta / 1.45, where 1.45 is the SiO2 index.

; Since there's no special lengthscale here, I'll just
; use microns.  In general, if you use units of x, the frequencies
; output are equivalent to x/lambda; so here, the freqeuncies will be
; output as um/lambda, e.g. 1.5um would correspond to the frequency
; 1/1.5 = 0.6667.

; define parameters which can easily be changed on the command-line
; (e.g.: mpb w=0.5 buried-strip.ctl)
(define-param w (/ 0.5 0.3))
(define-param h (/ 0.22 0.3))
(define Si (make dielectric (index 3.45)))


; Define the computational cell.  We'll make x the propagation direction.
; the other cell sizes should be big enough so that the boundaries are
; far away from the mode field.
(define-param sc-y 4) ; supercell width (um)
(define-param sc-z 4) ; supercell height (um)
(set! geometry-lattice (make lattice (size no-size sc-y sc-z)))

; define the 2d blocks for the strip and substrate
(set! geometry
      (list
       ( make block (size infinity w h) (center 0 0 0) (material Si)   )
       )
)
(set! default-material (make dielectric (index 1.45)))


; The k (i.e. beta, i.e. propagation constant) points to look at, in
; units of 2*pi/um.  We'll look at num-k points from k-min to k-max.
(define-param num-k 9)
(define-param k-min 0.1)
(define-param k-max 0.5)
(set! k-points (interpolate num-k (list (vector3 k-min) (vector3 k-max))))

(set-param! resolution 32) ; pixels/um

; Increase this to see more modes.  (The guided ones are the ones below the
; light line, i.e. those with frequencies < kmag / 1.45, where kmag
; is the corresponding column in the output if you grep for "freqs:".)
(set-param! num-bands 4)

(set-param! filename-prefix "strip-") ; use this prefix for output files

; compute num-bands lowest frequencies as a function of k. Also display
; "parities", i.e. whether the mode is symmetric or anti-symmetric
; through the y=0 and z=0 planes.
(run display-yparities display-zparities)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

