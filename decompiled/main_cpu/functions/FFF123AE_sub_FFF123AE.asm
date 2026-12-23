; ============================================================================
; Function: sub_FFF123AE
; Address:  0xFFF123AE - 0xFFF12401 (size=83 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1127E (sub_FFF268CD) [Code_Near_Call]
;   <- 0xFFF11783 (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF11F18 (sub_FFF26811) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF113ED (sub_FFF113ED) [Code_Near_Call]
;   -> 0xFFF12292 (sub_FFF12292) [Code_Near_Call]
;   -> 0xFFF1236F (sub_FFF1236F) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
; ============================================================================

sub_FFF123AE:
  ; XREF IN: 0xFFF1127E(Code_Near_Call), 0xFFF11783(Code_Near_Call), 0xFFF11F18(Code_Near_Call)
  FFF123AE  7EA6              push.l  r6
  FFF123B0  FB52748D0000      mov.l   #byte_8D74, r5  ; XREF OUT: 0x00008D74:byte_8D74
  FFF123B6  F457              btst    #7, [r5].b
  FFF123B8  201F              beq.b   loc_FFF123D7  ; XREF OUT: 0xFFF123D7:loc_FFF123D7
  FFF123BA  F05F              bclr    #7, [r5].b
  FFF123BC  FB62748D0000      mov.l   #byte_8D74, r6  ; XREF OUT: 0x00008D74:byte_8D74
  FFF123C2  3C6100            mov.b   #0, 1[r6]
  FFF123C5  05FBEAFF          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF123C9  75515D            cmp     #5Dh, r1 ; ']'
  FFF123CC  1E                bne.s   loc_FFF123D2  ; XREF OUT: 0xFFF123D2:loc_FFF123D2
  FFF123CD  0520F0FF          bsr.a   sub_FFF113ED  ; XREF OUT: 0xFFF113ED:sub_FFF113ED
  FFF123D1  0C                bra.s   loc_FFF123D5  ; XREF OUT: 0xFFF123D5:loc_FFF123D5
loc_FFF123D2:
  ; XREF IN: 0xFFF123CC(Code_Near_Jump)
  FFF123D2  39C0FE            bsr.w   sub_FFF12292  ; XREF OUT: 0xFFF12292:sub_FFF12292
loc_FFF123D5:
  ; XREF IN: 0xFFF123D1(Code_Near_Jump)
  FFF123D5  80E1              mov.b   r1, 2[r6]
loc_FFF123D7:
  ; XREF IN: 0xFFF123B8(Code_Near_Jump)
  FFF123D7  FB62748D0000      mov.l   #byte_8D74, r6  ; XREF OUT: 0x00008D74:byte_8D74
  FFF123DD  B06D              movu.b  1[r6], r5
  FFF123DF  715600            add     #0, r5, r6
  FFF123E2  13                beq.s   loc_FFF123E5  ; XREF OUT: 0xFFF123E5:loc_FFF123E5
  FFF123E3  6016              sub     #1, r6
loc_FFF123E5:
  ; XREF IN: 0xFFF123E2(Code_Near_Jump)
  FFF123E5  398AFF            bsr.w   sub_FFF1236F  ; XREF OUT: 0xFFF1236F:sub_FFF1236F
  FFF123E8  6101              cmp     #0, r1
  FFF123EA  2012              beq.b   loc_FFF123FC  ; XREF OUT: 0xFFF123FC:loc_FFF123FC
  FFF123EC  05D4EAFF          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF123F0  75515D            cmp     #5Dh, r1 ; ']'
  FFF123F3  17                beq.s   loc_FFF123FA  ; XREF OUT: 0xFFF123FA:loc_FFF123FA
  FFF123F4  3941F9            bsr.w   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF123F7  6111              cmp     #1, r1
  FFF123F9  1B                bne.s   loc_FFF123FC  ; XREF OUT: 0xFFF123FC:loc_FFF123FC
loc_FFF123FA:
  ; XREF IN: 0xFFF123F3(Code_Near_Jump)
  FFF123FA  6606              mov.l   #0, r6
loc_FFF123FC:
  ; XREF IN: 0xFFF123EA(Code_Near_Jump), 0xFFF123F9(Code_Near_Jump)
  FFF123FC  5B61              movu.b  r6, r1
  FFF123FE  3F6601            rtsd    #4, r6-r6
