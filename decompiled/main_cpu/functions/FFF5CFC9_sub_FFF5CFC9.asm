; ============================================================================
; Function: sub_FFF5CFC9
; Address:  0xFFF5CFC9 - 0xFFF5CFDB (size=18 bytes, chunks=1)
; Callers (35):
;   <- 0xFFF0DB75 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DFB3 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF6549D (sub_FFF65480) [Code_Near_Call]
;   <- 0xFFF65523 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF6556B (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF65698 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF65727 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF68D03 (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF68D4C (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF690A4 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF69132 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF69217 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69255 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF6930D (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69457 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF694E4 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69671 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF697F7 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF6985D (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69934 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF699FB (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69E5A (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69E89 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69ED3 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69F21 (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF69F88 (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF6A053 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A091 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A37A (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A51B (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A566 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A687 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A724 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A7D9 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6BB05 (sub_FFF6BAF9) [Code_Near_Call]
; ============================================================================

sub_FFF5CFC9:
  ; XREF IN: 0xFFF0DB75(Code_Near_Call), 0xFFF0DFB3(Code_Near_Call), 0xFFF6549D(Code_Near_Call), 0xFFF65523(Code_Near_Call), 0xFFF6556B(Code_Near_Call), 0xFFF65698(Code_Near_Call), 0xFFF65727(Code_Near_Call), 0xFFF68D03(Code_Near_Call), ... (+27)
  FFF5CFC9  FB428B160100      mov.l   #byte_1168B, r4  ; XREF OUT: 0x0001168B:byte_1168B
  FFF5CFCF  5845              movu.b  [r4], r5
  FFF5CFD1  6601              mov.l   #0, r1
  FFF5CFD3  6105              cmp     #0, r5
  FFF5CFD5  1D                bne.s   loc_FFF5CFDA  ; XREF OUT: 0xFFF5CFDA:loc_FFF5CFDA
  FFF5CFD6  6611              mov.l   #1, r1
  FFF5CFD8  C341              mov.b   r1, [r4]
loc_FFF5CFDA:
  ; XREF IN: 0xFFF5CFD5(Code_Near_Jump)
  FFF5CFDA  02                rts
