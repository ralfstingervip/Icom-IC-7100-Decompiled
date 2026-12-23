; ============================================================================
; Function: sub_FFF0BBB4
; Address:  0xFFF0BBB4 - 0xFFF0BBF7 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BC49 (sub_FFF0BBF7) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF68CB4 (sub_FFF68CB4) [Code_Near_Call]
;   -> 0xFFF0BB8D (sub_FFF0BB8D) [Code_Near_Call]
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
; ============================================================================

sub_FFF0BBB4:
  ; XREF IN: 0xFFF0BC49(Code_Near_Call)
  FFF0BBB4  6E67              pushm   r6-r7
  FFF0BBB6  5B17              movu.b  r1, r7
  FFF0BBB8  05FCD005          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF0BBBC  6606              mov.l   #0, r6
  FFF0BBBE  6101              cmp     #0, r1
  FFF0BBC0  201B              beq.b   loc_FFF0BBDB  ; XREF OUT: 0xFFF0BBDB:loc_FFF0BBDB
  FFF0BBC2  EF71              mov.l   r7, r1
  FFF0BBC4  39C9FF            bsr.w   sub_FFF0BB8D  ; XREF OUT: 0xFFF0BB8D:sub_FFF0BB8D
  FFF0BBC7  6111              cmp     #1, r1
  FFF0BBC9  2010              beq.b   loc_FFF0BBD9  ; XREF OUT: 0xFFF0BBD9:loc_FFF0BBD9
  FFF0BBCB  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0BBD1  5845              movu.b  [r4], r5
  FFF0BBD3  61E5              cmp     #0Eh, r5
  FFF0BBD5  14                beq.s   loc_FFF0BBD9  ; XREF OUT: 0xFFF0BBD9:loc_FFF0BBD9
  FFF0BBD6  61D5              cmp     #0Dh, r5
  FFF0BBD8  1B                bne.s   loc_FFF0BBDB  ; XREF OUT: 0xFFF0BBDB:loc_FFF0BBDB
loc_FFF0BBD9:
  ; XREF IN: 0xFFF0BBC9(Code_Near_Jump), 0xFFF0BBD5(Code_Near_Jump)
  FFF0BBD9  6616              mov.l   #1, r6
loc_FFF0BBDB:
  ; XREF IN: 0xFFF0BBC0(Code_Near_Jump), 0xFFF0BBD8(Code_Near_Jump)
  FFF0BBDB  05EFD005          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF0BBDF  6101              cmp     #0, r1
  FFF0BBE1  2011              beq.b   loc_FFF0BBF2  ; XREF OUT: 0xFFF0BBF2:loc_FFF0BBF2
  FFF0BBE3  FB52E0D4F7FF      mov.l   #unk_FFF7D4E0, r5  ; XREF OUT: 0xFFF7D4E0:unk_FFF7D4E0
  FFF0BBE9  6C47              shll    #4, r7
  FFF0BBEB  4B75              add     r7, r5
  FFF0BBED  F451              btst    #1, [r5].b
  FFF0BBEF  13                beq.s   loc_FFF0BBF2  ; XREF OUT: 0xFFF0BBF2:loc_FFF0BBF2
  FFF0BBF0  6616              mov.l   #1, r6
loc_FFF0BBF2:
  ; XREF IN: 0xFFF0BBE1(Code_Near_Jump), 0xFFF0BBEF(Code_Near_Jump)
  FFF0BBF2  EF61              mov.l   r6, r1
  FFF0BBF4  3F6702            rtsd    #8, r6-r7
