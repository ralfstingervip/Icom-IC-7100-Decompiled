; ============================================================================
; Function: sub_FFF6B8AC
; Address:  0xFFF6B8AC - 0xFFF6B92F (size=131 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6B826 (sub_FFF6B7D4) [Code_Near_Call]
;   <- 0xFFF6B836 (sub_FFF6B7D4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
; ============================================================================

sub_FFF6B8AC:
  ; XREF IN: 0xFFF6B826(Code_Near_Call), 0xFFF6B836(Code_Near_Call)
  FFF6B8AC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6B8B2  B94D              movu.w  0Ah[r4], r5
  FFF6B8B4  755536            cmp     #36h, r5 ; '6'
  FFF6B8B7  2028              beq.b   loc_FFF6B8DF  ; XREF OUT: 0xFFF6B8DF:loc_FFF6B8DF
  FFF6B8B9  3977FD            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF6B8BC  EF15              mov.l   r1, r5
  FFF6B8BE  FD748504          div     #4, r5
  FFF6B8C2  6345              mul     #4, r5
  FFF6B8C4  4351              sub     r5, r1
  FFF6B8C6  5B15              movu.b  r1, r5
  FFF6B8C8  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF6B8CE  751530            mul     #30h, r5 ; '0'
  FFF6B8D1  4B52              add     r5, r2
  FFF6B8D3  FB1230220000      mov.l   #byte_2230, r1  ; XREF OUT: 0x00002230:byte_2230
  FFF6B8D9  754330            mov.l   #30h, r3 ; '0'
  FFF6B8DC  7F8F              smovf
  FFF6B8DE  02                rts
loc_FFF6B8DF:
  ; XREF IN: 0xFFF6B8B7(Code_Near_Jump)
  FFF6B8DF  FB1230220000      mov.l   #byte_2230, r1  ; XREF OUT: 0x00002230:byte_2230
  FFF6B8E5  754330            mov.l   #30h, r3 ; '0'
  FFF6B8E8  6602              mov.l   #0, r2
  FFF6B8EA  7F88              sstr.b
  FFF6B8EC  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6B8F2  A9C5              mov.l   18h[r4], r5
  FFF6B8F4  FB42A8210000      mov.l   #byte_21A8, r4  ; XREF OUT: 0x000021A8:byte_21A8
  FFF6B8FA  E74528            mov.l   r5, 0A0h[r4]
  FFF6B8FD  FB22FC1A0000      mov.l   #byte_1AFC, r2  ; XREF OUT: 0x00001AFC:byte_1AFC
  FFF6B903  FB1254220000      mov.l   #byte_2254, r1  ; XREF OUT: 0x00002254:byte_2254
  FFF6B909  6683              mov.l   #8, r3
  FFF6B90B  7F8F              smovf
  FFF6B90D  FB22F41A0000      mov.l   #byte_1AF4, r2  ; XREF OUT: 0x00001AF4:byte_1AF4
  FFF6B913  FB124C220000      mov.l   #byte_224C, r1  ; XREF OUT: 0x0000224C:byte_224C
  FFF6B919  6683              mov.l   #8, r3
  FFF6B91B  7F8F              smovf
  FFF6B91D  FB1230220000      mov.l   #byte_2230, r1  ; XREF OUT: 0x00002230:byte_2230
  FFF6B923  FB22D81A0000      mov.l   #byte_1AD8, r2  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6B929  754314            mov.l   #14h, r3
  FFF6B92C  7F8F              smovf
  FFF6B92E  02                rts
