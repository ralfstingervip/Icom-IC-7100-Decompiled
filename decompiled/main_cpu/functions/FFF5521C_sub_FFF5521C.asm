; ============================================================================
; Function: sub_FFF5521C
; Address:  0xFFF5521C - 0xFFF55246 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF386EA (sub_FFF386EA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55D02 (sub_FFF55D02) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF5521C:
  ; XREF IN: 0xFFF386EA(Code_Near_Call)
  FFF5521C  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55222  F15F66            bclr    #7, 66h[r5].b
  FFF55225  397606            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55228  6141              cmp     #4, r1
  FFF5522A  14                beq.s   loc_FFF5522E  ; XREF OUT: 0xFFF5522E:loc_FFF5522E
  FFF5522B  39D70A            bsr.w   sub_FFF55D02  ; XREF OUT: 0xFFF55D02:sub_FFF55D02
loc_FFF5522E:
  ; XREF IN: 0xFFF5522A(Code_Near_Jump)
  FFF5522E  FB1282F20000      mov.l   #byte_F282, r1  ; XREF OUT: 0x0000F282:byte_F282
  FFF55234  FB22EBF10000      mov.l   #byte_F1EB, r2  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF5523A  75431F            mov.l   #1Fh, r3
  FFF5523D  7F8F              smovf
  FFF5523F  75417D            mov.l   #7Dh, r1 ; '}'
  FFF55242  04AB6EFE          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
