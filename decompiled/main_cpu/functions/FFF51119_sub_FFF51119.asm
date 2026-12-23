; ============================================================================
; Function: sub_FFF51119
; Address:  0xFFF51119 - 0xFFF51161 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA53 (sub_FFF3BA53) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF51119:
  ; XREF IN: 0xFFF3BA53(Code_Near_Jump)
  FFF51119  6601              mov.l   #0, r1
  FFF5111B  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51121  EF12              mov.l   r1, r2
  FFF51123  585F              movu.b  [r5], r15
  FFF51125  6643              mov.l   #4, r3
  FFF51127  FB42680D0000      mov.l   #byte_D68, r4  ; XREF OUT: 0x00000D68:byte_D68
loc_FFF5112D:
  ; XREF IN: 0xFFF51139(Code_Near_Jump)
  FFF5112D  06C44F            cmp     [r4].uw, r15
  FFF51130  1B                bne.s   loc_FFF51133  ; XREF OUT: 0xFFF51133:loc_FFF51133
  FFF51131  EF21              mov.l   r2, r1
loc_FFF51133:
  ; XREF IN: 0xFFF51130(Code_Near_Jump)
  FFF51133  6212              add     #1, r2
  FFF51135  6224              add     #2, r4
  FFF51137  6013              sub     #1, r3
  FFF51139  21F4              bne.b   loc_FFF5112D  ; XREF OUT: 0xFFF5112D:loc_FFF5112D
  FFF5113B  FB526111F5FF      mov.l   #sub_FFF51161, r5  ; XREF OUT: 0xFFF51161:sub_FFF51161
  FFF51141  7EA5              push.l  r5
  FFF51143  6040              sub     #4, sp
  FFF51145  5B11              movu.b  r1, r1
  FFF51147  FB32D40C0000      mov.l   #byte_CD4, r3  ; XREF OUT: 0x00000CD4:byte_CD4
  FFF5114D  6C41              shll    #4, r1
  FFF5114F  F80400            mov.b   #0, 8+var_8[sp]
  FFF51152  4B13              add     r1, r3
  FFF51154  754410            mov.l   #10h, r4
  FFF51157  6602              mov.l   #0, r2
  FFF51159  66C1              mov.l   #0Ch, r1
  FFF5115B  05BC44FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF5115F  6702              rtsd    #2
