; ============================================================================
; Function: sub_FFF1F914
; Address:  0xFFF1F914 - 0xFFF1F93E (size=42 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF1F985 (sub_FFF1F93E) [Code_Near_Call]
;   <- 0xFFF1FAF4 (sub_FFF1FA91) [Code_Near_Call]
;   <- 0xFFF1FB0D (sub_FFF1FA91) [Code_Near_Call]
;   <- 0xFFF1FB84 (sub_FFF1FB73) [Code_Near_Call]
;   <- 0xFFF1FC57 (sub_FFF1FC46) [Code_Near_Call]
;   <- 0xFFF1FD65 (sub_FFF1FD54) [Code_Near_Call]
;   <- 0xFFF1FFA4 (sub_FFF1FF91) [Code_Near_Call]
;   <- 0xFFF20476 (sub_FFF20451) [Code_Near_Call]
;   <- 0xFFF23CC4 (sub_FFF23CAC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1F829 (sub_FFF1F829) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F914:
  ; XREF IN: 0xFFF1F985(Code_Near_Call), 0xFFF1FAF4(Code_Near_Call), 0xFFF1FB0D(Code_Near_Call), 0xFFF1FB84(Code_Near_Call), 0xFFF1FC57(Code_Near_Call), 0xFFF1FD65(Code_Near_Call), 0xFFF1FFA4(Code_Near_Call), 0xFFF20476(Code_Near_Call), ... (+1)
  FFF1F914  6E68              pushm   r6-r8
  FFF1F916  EF17              mov.l   r1, r7
  FFF1F918  5F31              movu.w  r3, r1
  FFF1F91A  EF28              mov.l   r2, r8
  FFF1F91C  390DFF            bsr.w   sub_FFF1F829  ; XREF OUT: 0xFFF1F829:sub_FFF1F829
  FFF1F91F  711600            add     #0, r1, r6
  FFF1F922  200C              beq.b   loc_FFF1F92E  ; XREF OUT: 0xFFF1F92E:loc_FFF1F92E
  FFF1F924  6604              mov.l   #0, r4
  FFF1F926  7543C8            mov.l   #-38h, r3
  FFF1F929  EF71              mov.l   r7, r1
  FFF1F92B  EF82              mov.l   r8, r2
  FFF1F92D  09                bra.s   loc_FFF1F936  ; XREF OUT: 0xFFF1F936:loc_FFF1F936
loc_FFF1F92E:
  ; XREF IN: 0xFFF1F922(Code_Near_Jump)
  FFF1F92E  6602              mov.l   #0, r2
  FFF1F930  EF24              mov.l   r2, r4
  FFF1F932  EF23              mov.l   r2, r3
  FFF1F934  EF71              mov.l   r7, r1
loc_FFF1F936:
  ; XREF IN: 0xFFF1F92D(Code_Near_Jump)
  FFF1F936  391AF3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F939  EF61              mov.l   r6, r1
  FFF1F93B  3F6803            rtsd    #0Ch, r6-r8
