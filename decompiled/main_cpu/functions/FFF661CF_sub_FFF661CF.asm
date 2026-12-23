; ============================================================================
; Function: sub_FFF661CF
; Address:  0xFFF661CF - 0xFFF6621A (size=75 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0DB61 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DF87 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1CC7C (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF291AF (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF69CB3 (sub_FFF69CA2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
; ============================================================================

sub_FFF661CF:
  ; XREF IN: 0xFFF0DB61(Code_Near_Call), 0xFFF0DF87(Code_Near_Call), 0xFFF1CC7C(Code_Near_Call), 0xFFF291AF(Code_Near_Call), 0xFFF69CB3(Code_Near_Call)
  FFF661CF  7EA6              push.l  r6
  FFF661D1  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF661D7  5845              movu.b  [r4], r5
  FFF661D9  6606              mov.l   #0, r6
  FFF661DB  6105              cmp     #0, r5
  FFF661DD  2138              bne.b   loc_FFF66215  ; XREF OUT: 0xFFF66215:loc_FFF66215
  FFF661DF  054ACFFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF661E3  6101              cmp     #0, r1
  FFF661E5  2A30              bgt.b   loc_FFF66215  ; XREF OUT: 0xFFF66215:loc_FFF66215
  FFF661E7  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF661ED  5845              movu.b  [r4], r5
  FFF661EF  6105              cmp     #0, r5
  FFF661F1  2124              bne.b   loc_FFF66215  ; XREF OUT: 0xFFF66215:loc_FFF66215
  FFF661F3  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF661F9  5845              movu.b  [r4], r5
  FFF661FB  6105              cmp     #0, r5
  FFF661FD  2118              bne.b   loc_FFF66215  ; XREF OUT: 0xFFF66215:loc_FFF66215
  FFF661FF  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF66205  5845              movu.b  [r4], r5
  FFF66207  6105              cmp     #0, r5
  FFF66209  210C              bne.b   loc_FFF66215  ; XREF OUT: 0xFFF66215:loc_FFF66215
  FFF6620B  05E4E3FF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF6620F  6101              cmp     #0, r1
  FFF66211  2A04              bgt.b   loc_FFF66215  ; XREF OUT: 0xFFF66215:loc_FFF66215
  FFF66213  6616              mov.l   #1, r6
loc_FFF66215:
  ; XREF IN: 0xFFF661DD(Code_Near_Jump), 0xFFF661E5(Code_Near_Jump), 0xFFF661F1(Code_Near_Jump), 0xFFF661FD(Code_Near_Jump), 0xFFF66209(Code_Near_Jump), 0xFFF66211(Code_Near_Jump)
  FFF66215  EF61              mov.l   r6, r1
  FFF66217  3F6601            rtsd    #4, r6-r6
