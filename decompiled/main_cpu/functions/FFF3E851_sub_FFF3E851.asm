; ============================================================================
; Function: sub_FFF3E851
; Address:  0xFFF3E851 - 0xFFF3E87B (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3E3AD (sub_FFF3E37B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF3E851:
  ; XREF IN: 0xFFF3E3AD(Code_Near_Call)
  FFF3E851  5B11              movu.b  r1, r1
  FFF3E853  FB32F9D90000      mov.l   #byte_D9F9, r3  ; XREF OUT: 0x0000D9F9:byte_D9F9
  FFF3E859  4431              cmp     [r3], r1
  FFF3E85B  201F              beq.b   loc_FFF3E87A  ; XREF OUT: 0xFFF3E87A:loc_FFF3E87A
  FFF3E85D  EF15              mov.l   r1, r5
  FFF3E85F  6604              mov.l   #0, r4
  FFF3E861  C331              mov.b   r1, [r3]
  FFF3E863  751511            mul     #11h, r5
  FFF3E866  73412DB500        add     #0B52Dh, r4, r1
  FFF3E86B  FB22E8D90000      mov.l   #byte_D9E8, r2  ; XREF OUT: 0x0000D9E8:byte_D9E8
  FFF3E871  4B51              add     r5, r1
  FFF3E873  754311            mov.l   #11h, r3
  FFF3E876  04388DFD          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
loc_FFF3E87A:
  ; XREF IN: 0xFFF3E85B(Code_Near_Jump)
  FFF3E87A  02                rts
