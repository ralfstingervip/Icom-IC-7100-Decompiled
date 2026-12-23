; ============================================================================
; Function: sub_FFF3E27F
; Address:  0xFFF3E27F - 0xFFF3E2CF (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3E1CA (sub_FFF3E140) [Code_Near_Call]
; ============================================================================

sub_FFF3E27F:
  ; XREF IN: 0xFFF3E1CA(Code_Near_Call)
  FFF3E27F  7EA6              push.l  r6
  FFF3E281  FB5284D90000      mov.l   #byte_D984, r5  ; XREF OUT: 0x0000D984:byte_D984
  FFF3E287  59543E            movu.b  3Eh[r5], r4
  FFF3E28A  6014              sub     #1, r4
  FFF3E28C  5B4F              movu.b  r4, r15
  FFF3E28E  755F3C            cmp     #3Ch, r15 ; '<'
  FFF3E291  2A3B              bgt.b   loc_FFF3E2CC  ; XREF OUT: 0xFFF3E2CC:loc_FFF3E2CC
  FFF3E293  FB62D4DA0000      mov.l   #byte_DAD4, r6  ; XREF OUT: 0x0000DAD4:byte_DAD4
  FFF3E299  5862              movu.b  [r6], r2
  FFF3E29B  6601              mov.l   #0, r1
  FFF3E29D  FB4286D90000      mov.l   #byte_D986, r4  ; XREF OUT: 0x0000D986:byte_D986
  FFF3E2A3  2E23              bra.b   loc_FFF3E2C6  ; XREF OUT: 0xFFF3E2C6:loc_FFF3E2C6
loc_FFF3E2A5:
  ; XREF IN: 0xFFF3E2C8(Code_Near_Jump)
  FFF3E2A5  75523C            cmp     #3Ch, r2 ; '<'
  FFF3E2A8  2304              bltu.b  loc_FFF3E2AC  ; XREF OUT: 0xFFF3E2AC:loc_FFF3E2AC
  FFF3E2AA  6602              mov.l   #0, r2
loc_FFF3E2AC:
  ; XREF IN: 0xFFF3E2A8(Code_Near_Jump)
  FFF3E2AC  5845              movu.b  [r4], r5
  FFF3E2AE  FB3298DA0000      mov.l   #byte_DA98, r3  ; XREF OUT: 0x0000DA98:byte_DA98
  FFF3E2B4  FE0235            mov.b   r5, [r2, r3]
  FFF3E2B7  6212              add     #1, r2
  FFF3E2B9  5B22              movu.b  r2, r2
  FFF3E2BB  75523C            cmp     #3Ch, r2 ; '<'
  FFF3E2BE  2304              bltu.b  loc_FFF3E2C2  ; XREF OUT: 0xFFF3E2C2:loc_FFF3E2C2
  FFF3E2C0  6602              mov.l   #0, r2
loc_FFF3E2C2:
  ; XREF IN: 0xFFF3E2BE(Code_Near_Jump)
  FFF3E2C2  6211              add     #1, r1
  FFF3E2C4  6214              add     #1, r4
loc_FFF3E2C6:
  ; XREF IN: 0xFFF3E2A3(Code_Near_Jump)
  FFF3E2C6  47F1              cmp     r15, r1
  FFF3E2C8  29DD              blt.b   loc_FFF3E2A5  ; XREF OUT: 0xFFF3E2A5:loc_FFF3E2A5
  FFF3E2CA  C362              mov.b   r2, [r6]
loc_FFF3E2CC:
  ; XREF IN: 0xFFF3E291(Code_Near_Jump)
  FFF3E2CC  3F6601            rtsd    #4, r6-r6
