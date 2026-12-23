; ============================================================================
; Function: sub_FFF3D1FB
; Address:  0xFFF3D1FB - 0xFFF3D233 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21166 (sub_FFF210FB) [Code_Near_Call]
;   <- 0xFFF3D39D (sub_FFF3D39D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3D28B (sub_FFF3D28B) [Code_Near_Jump]
; ============================================================================

sub_FFF3D1FB:
  ; XREF IN: 0xFFF21166(Code_Near_Call), 0xFFF3D39D(Code_Near_Call)
  FFF3D1FB  FB32E9C30000      mov.l   #byte_C3E9, r3  ; XREF OUT: 0x0000C3E9:byte_C3E9
  FFF3D201  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D207  5831              movu.b  [r3], r1
  FFF3D209  C5340230          mov.b   2[r3], 30h[r4]
  FFF3D20D  C534012F          mov.b   1[r3], 2Fh[r4]
  FFF3D211  C534032D          mov.b   3[r3], 2Dh[r4]
  FFF3D215  FB323FD90000      mov.l   #byte_D93F, r3  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3D21B  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3D221  C7412E            mov.b   r1, 2Eh[r4]
  FFF3D224  F83400            mov.b   #0, [r3]
  FFF3D227  F457              btst    #7, [r5].b
  FFF3D229  1E                bne.s   loc_FFF3D22F  ; XREF OUT: 0xFFF3D22F:loc_FFF3D22F
  FFF3D22A  F84402            mov.b   #2, [r4]
  FFF3D22D  2E5E              bra.b   sub_FFF3D28B  ; XREF OUT: 0xFFF3D28B:sub_FFF3D28B
loc_FFF3D22F:
  ; XREF IN: 0xFFF3D229(Code_Near_Jump)
  FFF3D22F  F84401            mov.b   #1, [r4]
  FFF3D232  02                rts
