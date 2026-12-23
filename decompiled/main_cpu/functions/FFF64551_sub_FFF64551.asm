; ============================================================================
; Function: sub_FFF64551
; Address:  0xFFF64551 - 0xFFF6457D (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67FFF (sub_FFF67B96) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF64551:
  ; XREF IN: 0xFFF67FFF(Code_Near_Call)
  FFF64551  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF64557  CC45              mov.b   [r4], r5
  FFF64559  6105              cmp     #0, r5
  FFF6455B  2121              bne.b   loc_FFF6457C  ; XREF OUT: 0xFFF6457C:loc_FFF6457C
  FFF6455D  FB52E0180000      mov.l   #byte_18E0, r5  ; XREF OUT: 0x000018E0:byte_18E0
  FFF64563  E351              mov.l   r1, [r5]
  FFF64565  FB52E4180000      mov.l   #byte_18E4, r5  ; XREF OUT: 0x000018E4:byte_18E4
  FFF6456B  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF64571  E352              mov.l   r2, [r5]
  FFF64573  F84406            mov.b   #6, [r4]
  FFF64576  66C1              mov.l   #0Ch, r1
  FFF64578  04D8C0F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
loc_FFF6457C:
  ; XREF IN: 0xFFF6455B(Code_Near_Jump)
  FFF6457C  02                rts
