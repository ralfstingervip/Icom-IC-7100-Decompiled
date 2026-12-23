; ============================================================================
; Function: sub_FFF6AFB8
; Address:  0xFFF6AFB8 - 0xFFF6B01A (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37C65 (sub_FFF37C62) [Code_Near_Jump]
; Callees (6):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF662DF (sub_FFF662DF) [Code_Near_Call]
;   -> 0xFFF65953 (sub_FFF65953) [Code_Near_Call]
;   -> 0xFFF66250 (sub_FFF66250) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
; ============================================================================

sub_FFF6AFB8:
  ; XREF IN: 0xFFF37C65(Code_Near_Jump), 0xFFF7FBAC(Data_Offset)
  FFF6AFB8  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6AFBE  5845              movu.b  [r4], r5
  FFF6AFC0  6105              cmp     #0, r5
  FFF6AFC2  213E              bne.b   loc_FFF6B000  ; XREF OUT: 0xFFF6B000:loc_FFF6B000
  FFF6AFC4  FB42E3C30000      mov.l   #byte_C3E3, r4  ; XREF OUT: 0x0000C3E3:byte_C3E3
  FFF6AFCA  5845              movu.b  [r4], r5
  FFF6AFCC  6105              cmp     #0, r5
  FFF6AFCE  2132              bne.b   loc_FFF6B000  ; XREF OUT: 0xFFF6B000:loc_FFF6B000
  FFF6AFD0  66E1              mov.l   #0Eh, r1
  FFF6AFD2  39EE03            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AFD5  6101              cmp     #0, r1
  FFF6AFD7  2140              bne.b   loc_FFF6B017  ; XREF OUT: 0xFFF6B017:loc_FFF6B017
  FFF6AFD9  0506B3FF          bsr.a   sub_FFF662DF  ; XREF OUT: 0xFFF662DF:sub_FFF662DF
  FFF6AFDD  6611              mov.l   #1, r1
  FFF6AFDF  0574A9FF          bsr.a   sub_FFF65953  ; XREF OUT: 0xFFF65953:sub_FFF65953
  FFF6AFE3  6651              mov.l   #5, r1
  FFF6AFE5  056EA9FF          bsr.a   sub_FFF65953  ; XREF OUT: 0xFFF65953:sub_FFF65953
  FFF6AFE9  6691              mov.l   #9, r1
  FFF6AFEB  0568A9FF          bsr.a   sub_FFF65953  ; XREF OUT: 0xFFF65953:sub_FFF65953
  FFF6AFEF  6612              mov.l   #1, r2
  FFF6AFF1  FB42E3C30000      mov.l   #byte_C3E3, r4  ; XREF OUT: 0x0000C3E3:byte_C3E3
  FFF6AFF7  C342              mov.b   r2, [r4]
  FFF6AFF9  6603              mov.l   #0, r3
  FFF6AFFB  754114            mov.l   #14h, r1
  FFF6AFFE  2E15              bra.b   loc_FFF6B013  ; XREF OUT: 0xFFF6B013:loc_FFF6B013
loc_FFF6B000:
  ; XREF IN: 0xFFF6AFC2(Code_Near_Jump), 0xFFF6AFCE(Code_Near_Jump)
  FFF6B000  0550B2FF          bsr.a   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
  FFF6B004  6603              mov.l   #0, r3
  FFF6B006  FB42E3C30000      mov.l   #byte_C3E3, r4  ; XREF OUT: 0x0000C3E3:byte_C3E3
  FFF6B00C  C343              mov.b   r3, [r4]
  FFF6B00E  6612              mov.l   #1, r2
  FFF6B010  754115            mov.l   #15h, r1
loc_FFF6B013:
  ; XREF IN: 0xFFF6AFFE(Code_Near_Jump)
  FFF6B013  049B5FFA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6B017:
  ; XREF IN: 0xFFF6AFD7(Code_Near_Jump)
  FFF6B017  38DC03            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
