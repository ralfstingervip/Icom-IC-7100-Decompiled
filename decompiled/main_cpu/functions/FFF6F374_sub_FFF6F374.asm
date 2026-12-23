; ============================================================================
; Function: sub_FFF6F374
; Address:  0xFFF6F374 - 0xFFF6F3AD (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F2C9 (sub_FFF6F2B1) [Code_Near_Call]
;   <- 0xFFF6F2ED (sub_FFF6F2CF) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54DF9 (sub_FFF54DF9) [Code_Near_Call]
;   -> 0xFFF54E12 (sub_FFF54E12) [Code_Near_Call]
;   -> 0xFFF54E2B (sub_FFF54E2B) [Code_Near_Call]
; ============================================================================

sub_FFF6F374:
  ; XREF IN: 0xFFF6F2C9(Code_Near_Call), 0xFFF6F2ED(Code_Near_Call)
  FFF6F374  7EA6              push.l  r6
  FFF6F376  05535AFE          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF6F37A  6101              cmp     #0, r1
  FFF6F37C  202E              beq.b   loc_FFF6F3AA  ; XREF OUT: 0xFFF6F3AA:loc_FFF6F3AA
  FFF6F37E  05B85AFE          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF6F382  EF16              mov.l   r1, r6
  FFF6F384  FB12AE270000      mov.l   #byte_27AE, r1  ; XREF OUT: 0x000027AE:byte_27AE
  FFF6F38A  EF62              mov.l   r6, r2
  FFF6F38C  056D5AFE          bsr.a   sub_FFF54DF9  ; XREF OUT: 0xFFF54DF9:sub_FFF54DF9
  FFF6F390  FB12B2270000      mov.l   #byte_27B2, r1  ; XREF OUT: 0x000027B2:byte_27B2
  FFF6F396  EF62              mov.l   r6, r2
  FFF6F398  057A5AFE          bsr.a   sub_FFF54E12  ; XREF OUT: 0xFFF54E12:sub_FFF54E12
  FFF6F39C  EF61              mov.l   r6, r1
  FFF6F39E  058D5AFE          bsr.a   sub_FFF54E2B  ; XREF OUT: 0xFFF54E2B:sub_FFF54E2B
  FFF6F3A2  FB52A0270000      mov.l   #byte_27A0, r5  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F3A8  A1D1              mov.l   r1, 18h[r5]
loc_FFF6F3AA:
  ; XREF IN: 0xFFF6F37C(Code_Near_Jump)
  FFF6F3AA  3F6601            rtsd    #4, r6-r6
