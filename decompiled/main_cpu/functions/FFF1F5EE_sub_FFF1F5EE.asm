; ============================================================================
; Function: sub_FFF1F5EE
; Address:  0xFFF1F5EE - 0xFFF1F60A (size=28 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF56FA5 (sub_FFF56FA5) [Code_Near_Call]
;   -> 0xFFF56CD2 (sub_FFF56CD2) [Code_Near_Call]
; ============================================================================

sub_FFF1F5EE:
  ; XREF IN: 0xFFF7F6B4(Data_Offset)
  FFF1F5EE  7EA6              push.l  r6
  FFF1F5F0  05B57903          bsr.a   sub_FFF56FA5  ; XREF OUT: 0xFFF56FA5:sub_FFF56FA5
  FFF1F5F4  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1F5FA  6626              mov.l   #2, r6
  FFF1F5FC  F457              btst    #7, [r5].b
  FFF1F5FE  1F                bne.s   loc_FFF1F605  ; XREF OUT: 0xFFF1F605:loc_FFF1F605
  FFF1F5FF  05D37603          bsr.a   sub_FFF56CD2  ; XREF OUT: 0xFFF56CD2:sub_FFF56CD2
  FFF1F603  6646              mov.l   #4, r6
loc_FFF1F605:
  ; XREF IN: 0xFFF1F5FE(Code_Near_Jump)
  FFF1F605  EF61              mov.l   r6, r1
  FFF1F607  3F6601            rtsd    #4, r6-r6
