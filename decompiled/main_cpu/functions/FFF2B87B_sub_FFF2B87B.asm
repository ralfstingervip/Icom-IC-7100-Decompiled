; ============================================================================
; Function: sub_FFF2B87B
; Address:  0xFFF2B87B - 0xFFF2B8AD (size=50 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF0949A (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF2C6DC (sub_FFF2C6CC) [Code_Near_Call]
;   <- 0xFFF3B333 (sub_FFF3B325) [Code_Near_Call]
;   <- 0xFFF3B35D (sub_FFF3B345) [Code_Near_Call]
;   <- 0xFFF3B3FC (sub_FFF3B3EA) [Code_Near_Call]
;   <- 0xFFF3B48F (sub_FFF3B40E) [Code_Near_Call]
;   <- 0xFFF3B501 (sub_FFF3B4ED) [Code_Near_Call]
;   <- 0xFFF3B70A (sub_FFF3B6FA) [Code_Near_Call]
;   <- 0xFFF3B7BF (sub_FFF3B7AF) [Code_Near_Call]
;   <- 0xFFF3B95E (sub_FFF3B93D) [Code_Near_Call]
;   <- 0xFFF3B98A (sub_FFF3B96C) [Code_Near_Call]
;   <- 0xFFF3B9A3 (sub_FFF3B995) [Code_Near_Call]
;   <- 0xFFF3BA27 (sub_FFF3BA13) [Code_Near_Call]
;   <- 0xFFF3BA80 (sub_FFF3BA6A) [Code_Near_Call]
;   <- 0xFFF3BA91 (sub_FFF3BA87) [Code_Near_Call]
;   <- 0xFFF3BADA (sub_FFF3BAC5) [Code_Near_Call]
;   <- 0xFFF3BAEE (sub_FFF3BAE0) [Code_Near_Call]
;   <- 0xFFF3BBF8 (sub_FFF3BBE4) [Code_Near_Call]
;   <- 0xFFF3BC34 (sub_FFF3BC1F) [Code_Near_Call]
;   <- 0xFFF3BC98 (sub_FFF3BC8B) [Code_Near_Call]
;   <- 0xFFF3BCE6 (sub_FFF3BCC8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2B7F1 (sub_FFF2B7F1) [Code_Near_Call]
;   -> 0xFFF3BE25 (sub_FFF3BE25) [Code_Near_Call]
; ============================================================================

sub_FFF2B87B:
  ; XREF IN: 0xFFF0949A(Code_Near_Call), 0xFFF2C6DC(Code_Near_Call), 0xFFF3B333(Code_Near_Call), 0xFFF3B35D(Code_Near_Call), 0xFFF3B3FC(Code_Near_Call), 0xFFF3B48F(Code_Near_Call), 0xFFF3B501(Code_Near_Call), 0xFFF3B70A(Code_Near_Call), ... (+13)
  FFF2B87B  5F11              movu.w  r1, r1
  FFF2B87D  FDA212            shar    #2, r1, r2
  FFF2B880  6C22              shll    #2, r2
  FFF2B882  5F22              movu.w  r2, r2
  FFF2B884  396DFF            bsr.w   sub_FFF2B7F1  ; XREF OUT: 0xFFF2B7F1:sub_FFF2B7F1
  FFF2B887  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2B88D  B959              movu.w  0Ah[r5], r1
  FFF2B88F  05960501          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF2B893  6111              cmp     #1, r1
  FFF2B895  2117              bne.b   loc_FFF2B8AC  ; XREF OUT: 0xFFF2B8AC:loc_FFF2B8AC
  FFF2B897  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2B89D  B15D              movu.b  5[r5], r5
  FFF2B89F  FB325CC60000      mov.l   #byte_C65C, r3  ; XREF OUT: 0x0000C65C:byte_C65C
  FFF2B8A5  6335              mul     #3, r5
  FFF2B8A7  6604              mov.l   #0, r4
  FFF2B8A9  FE0534            mov.b   r4, [r5, r3]
loc_FFF2B8AC:
  ; XREF IN: 0xFFF2B895(Code_Near_Jump)
  FFF2B8AC  02                rts
