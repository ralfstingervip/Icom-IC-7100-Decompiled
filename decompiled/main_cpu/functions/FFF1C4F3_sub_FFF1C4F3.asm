; ============================================================================
; Function: sub_FFF1C4F3
; Address:  0xFFF1C4F3 - 0xFFF1C530 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B998 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
; ============================================================================

sub_FFF1C4F3:
  ; XREF IN: 0xFFF1B998(Code_Near_Call)
  FFF1C4F3  7EA6              push.l  r6
  FFF1C4F5  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C4FB  5845              movu.b  [r4], r5
  FFF1C4FD  6606              mov.l   #0, r6
  FFF1C4FF  6105              cmp     #0, r5
  FFF1C501  2124              bne.b   loc_FFF1C525  ; XREF OUT: 0xFFF1C525:loc_FFF1C525
  FFF1C503  057AFCFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C507  6101              cmp     #0, r1
  FFF1C509  211C              bne.b   loc_FFF1C525  ; XREF OUT: 0xFFF1C525:loc_FFF1C525
  FFF1C50B  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C511  5845              movu.b  [r4], r5
  FFF1C513  6115              cmp     #1, r5
  FFF1C515  2110              bne.b   loc_FFF1C525  ; XREF OUT: 0xFFF1C525:loc_FFF1C525
  FFF1C517  FB52B8B50000      mov.l   #byte_B5B8, r5  ; XREF OUT: 0x0000B5B8:byte_B5B8
  FFF1C51D  F455              btst    #5, [r5].b
  FFF1C51F  16                beq.s   loc_FFF1C525  ; XREF OUT: 0xFFF1C525:loc_FFF1C525
  FFF1C520  F452              btst    #2, [r5].b
  FFF1C522  13                beq.s   loc_FFF1C525  ; XREF OUT: 0xFFF1C525:loc_FFF1C525
  FFF1C523  6616              mov.l   #1, r6
loc_FFF1C525:
  ; XREF IN: 0xFFF1C501(Code_Near_Jump), 0xFFF1C509(Code_Near_Jump), 0xFFF1C515(Code_Near_Jump), 0xFFF1C51F(Code_Near_Jump), 0xFFF1C522(Code_Near_Jump)
  FFF1C525  FB52F6AA0000      mov.l   #byte_AAF6, r5  ; XREF OUT: 0x0000AAF6:byte_AAF6
  FFF1C52B  C356              mov.b   r6, [r5]
  FFF1C52D  3F6601            rtsd    #4, r6-r6
