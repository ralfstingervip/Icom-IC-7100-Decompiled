; ============================================================================
; Function: sub_FFF36FBC
; Address:  0xFFF36FBC - 0xFFF36FF1 (size=53 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF378A5 (sub_FFF37827) [Code_Near_Call]
;   <- 0xFFF37B80 (sub_FFF37B72) [Code_Near_Jump]
;   <- 0xFFF37C9E (sub_FFF37C90) [Code_Near_Jump]
;   <- 0xFFF383FE (sub_FFF383DE) [Code_Near_Call]
; ============================================================================

sub_FFF36FBC:
  ; XREF IN: 0xFFF378A5(Code_Near_Call), 0xFFF37B80(Code_Near_Jump), 0xFFF37C9E(Code_Near_Jump), 0xFFF383FE(Code_Near_Call)
  FFF36FBC  7EA6              push.l  r6
  FFF36FBE  5B15              movu.b  r1, r5
  FFF36FC0  FB3204FEF7FF      mov.l   #unk_FFF7FE04, r3  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF36FC6  751530            mul     #30h, r5 ; '0'
  FFF36FC9  4B53              add     r5, r3
  FFF36FCB  AAB9              mov.l   2Ch[r3], r1
  FFF36FCD  EF26              mov.l   r2, r6
  FFF36FCF  660F              mov.l   #0, r15
  FFF36FD1  6101              cmp     #0, r1
  FFF36FD3  2019              beq.b   loc_FFF36FEC  ; XREF OUT: 0xFFF36FEC:loc_FFF36FEC
  FFF36FD5  6602              mov.l   #0, r2
  FFF36FD7  B03C              movu.b  1[r3], r4
  FFF36FD9  2E0D              bra.b   loc_FFF36FE6  ; XREF OUT: 0xFFF36FE6:loc_FFF36FE6
loc_FFF36FDB:
  ; XREF IN: 0xFFF36FEA(Code_Near_Jump)
  FFF36FDB  FF2521            add     r2, r1, r5
  FFF36FDE  4456              cmp     [r5], r6
  FFF36FE0  1C                bne.s   loc_FFF36FE4  ; XREF OUT: 0xFFF36FE4:loc_FFF36FE4
  FFF36FE1  EF2F              mov.l   r2, r15
  FFF36FE3  09                bra.s   loc_FFF36FEC  ; XREF OUT: 0xFFF36FEC:loc_FFF36FEC
loc_FFF36FE4:
  ; XREF IN: 0xFFF36FE0(Code_Near_Jump)
  FFF36FE4  6212              add     #1, r2
loc_FFF36FE6:
  ; XREF IN: 0xFFF36FD9(Code_Near_Jump)
  FFF36FE6  5B22              movu.b  r2, r2
  FFF36FE8  4742              cmp     r4, r2
  FFF36FEA  2BF1              ble.b   loc_FFF36FDB  ; XREF OUT: 0xFFF36FDB:loc_FFF36FDB
loc_FFF36FEC:
  ; XREF IN: 0xFFF36FD3(Code_Near_Jump), 0xFFF36FE3(Code_Near_Jump)
  FFF36FEC  5BF1              movu.b  r15, r1
  FFF36FEE  3F6601            rtsd    #4, r6-r6
