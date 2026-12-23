; ============================================================================
; Function: sub_FFF36100
; Address:  0xFFF36100 - 0xFFF36134 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D91 (sub_FFF35D6D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A28 (sub_FFF43A28) [Code_Near_Call]
; ============================================================================

sub_FFF36100:
  ; XREF IN: 0xFFF35D91(Code_Near_Call)
  FFF36100  7EA6              push.l  r6
  FFF36102  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF36108  A83E              mov.l   4[r3], r6
  FFF3610A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF36110  7B36              bclr    #13h, r6
  FFF36112  F457              btst    #7, [r5].b
  FFF36114  2115              bne.b   loc_FFF36129  ; XREF OUT: 0xFFF36129:loc_FFF36129
  FFF36116  0512D900          bsr.a   sub_FFF43A28  ; XREF OUT: 0xFFF43A28:sub_FFF43A28
  FFF3611A  6C41              shll    #4, r1
  FFF3611C  FB52DB73F8FF      mov.l   #unk_FFF873DB, r5  ; XREF OUT: 0xFFF873DB:unk_FFF873DB
  FFF36122  FEC155            movu.b  [r1, r5], r5
  FFF36125  6D05              shll    #10h, r5
  FFF36127  5756              or      r5, r6
loc_FFF36129:
  ; XREF IN: 0xFFF36114(Code_Near_Jump)
  FFF36129  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF3612F  A03E              mov.l   r6, 4[r3]
  FFF36131  3F6601            rtsd    #4, r6-r6
