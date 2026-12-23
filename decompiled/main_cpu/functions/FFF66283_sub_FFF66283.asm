; ============================================================================
; Function: sub_FFF66283
; Address:  0xFFF66283 - 0xFFF662B7 (size=52 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF0C1D5 (sub_FFF0C1C0) [Code_Near_Call]
;   <- 0xFFF0C2F0 (sub_FFF0C2E8) [Code_Near_Call]
;   <- 0xFFF0C3E1 (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0D7C0 (sub_FFF0D799) [Code_Near_Call]
;   <- 0xFFF0D85D (sub_FFF0D83B) [Code_Near_Call]
;   <- 0xFFF1CC54 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29181 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF67571 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF67582 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF67593 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF675B5 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF675BE (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF675D4 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF67604 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF6A664 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A704 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF66250 (sub_FFF66250) [Code_Near_Call]
; ============================================================================

sub_FFF66283:
  ; XREF IN: 0xFFF0C1D5(Code_Near_Call), 0xFFF0C2F0(Code_Near_Call), 0xFFF0C3E1(Code_Near_Call), 0xFFF0D7C0(Code_Near_Call), 0xFFF0D85D(Code_Near_Call), 0xFFF1CC54(Code_Near_Call), 0xFFF29181(Code_Near_Call), 0xFFF67571(Code_Near_Call), ... (+8)
  FFF66283  6E67              pushm   r6-r7
  FFF66285  EF26              mov.l   r2, r6
  FFF66287  EF17              mov.l   r1, r7
  FFF66289  39C7FF            bsr.w   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
  FFF6628C  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF66292  5B66              movu.b  r6, r6
  FFF66294  F84400            mov.b   #0, [r4]
  FFF66297  6106              cmp     #0, r6
  FFF66299  12                beq.s   loc_FFF662A3  ; XREF OUT: 0xFFF662A3:loc_FFF662A3
  FFF6629A  FB42801E0000      mov.l   #byte_1E80, r4  ; XREF OUT: 0x00001E80:byte_1E80
  FFF662A0  F84401            mov.b   #1, [r4]
loc_FFF662A3:
  ; XREF IN: 0xFFF66299(Code_Near_Jump)
  FFF662A3  5B77              movu.b  r7, r7
  FFF662A5  6107              cmp     #0, r7
  FFF662A7  200D              beq.b   loc_FFF662B4  ; XREF OUT: 0xFFF662B4:loc_FFF662B4
  FFF662A9  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF662AF  FA44300100        mov.b   #0, 130h[r4]
loc_FFF662B4:
  ; XREF IN: 0xFFF662A7(Code_Near_Jump)
  FFF662B4  3F6702            rtsd    #8, r6-r7
