; ============================================================================
; Function: sub_FFF0AA3B
; Address:  0xFFF0AA3B - 0xFFF0AA62 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0AB56 (sub_FFF0AB3C) [Code_Near_Call]
; ============================================================================

sub_FFF0AA3B:
  ; XREF IN: 0xFFF0AB56(Code_Near_Call)
  FFF0AA3B  B103              movu.b  arg_0[sp], r3
  FFF0AA3D  F50704            btst    #7, arg_0[sp].b
  FFF0AA40  FCDB52            scgeu.l r5
  FFF0AA43  FD2015            mov.b   r5, [r1+]
  FFF0AA46  FDDD35            shll    #1Dh, r3, r5
  FFF0AA49  69E5              shlr    #1Eh, r5
  FFF0AA4B  FDD934            shll    #19h, r3, r4
  FFF0AA4E  6C45              shll    #4, r5
  FFF0AA50  69E4              shlr    #1Eh, r4
  FFF0AA52  4B45              add     r4, r5
  FFF0AA54  6DB3              shll    #1Bh, r3
  FFF0AA56  FD2015            mov.b   r5, [r1+]
  FFF0AA59  FD9E35            shlr    #1Eh, r3, r5
  FFF0AA5C  6C45              shll    #4, r5
  FFF0AA5E  FD2015            mov.b   r5, [r1+]
  FFF0AA61  02                rts
