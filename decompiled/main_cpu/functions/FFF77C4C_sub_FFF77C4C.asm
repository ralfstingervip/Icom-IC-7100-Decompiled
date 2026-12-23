; ============================================================================
; Function: sub_FFF77C4C
; Address:  0xFFF77C4C - 0xFFF77CAA (size=94 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF77CFE (sub_FFF77CE9) [Code_Near_Call]
;   <- 0xFFF77D0C (sub_FFF77CE9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
;   -> 0xFFF7700C (sub_FFF7700C) [Code_Near_Call]
;   -> 0xFFF7724A (sub_FFF7724A) [Code_Near_Call]
; ============================================================================

sub_FFF77C4C:
  ; XREF IN: 0xFFF77CFE(Code_Near_Call), 0xFFF77D0C(Code_Near_Call)
  FFF77C4C  6E6B              pushm   r6-r11
  FFF77C4E  EF39              mov.l   r3, r9
  FFF77C50  6423              and     #2, r3
  FFF77C52  EF3B              mov.l   r3, r11
  FFF77C54  EF2A              mov.l   r2, r10
  FFF77C56  EF18              mov.l   r1, r8
loc_FFF77C58:
  ; XREF IN: 0xFFF77C71(Code_Near_Jump), 0xFFF77C87(Code_Near_Jump)
  FFF77C58  EC86              mov.l   [r8], r6
  FFF77C5A  2E44              bra.b   loc_FFF77C9E  ; XREF OUT: 0xFFF77C9E:loc_FFF77C9E
loc_FFF77C5C:
  ; XREF IN: 0xFFF77CA0(Code_Near_Jump)
  FFF77C5C  A9EF              mov.l   1Ch[r6], r7
  FFF77C5E  06846A            cmp     [r6].l, r10
  FFF77C61  213B              bne.b   loc_FFF77C9C  ; XREF OUT: 0xFFF77C9C:loc_FFF77C9C
  FFF77C63  A86D              mov.l   4[r6], r5
  FFF77C65  6105              cmp     #0, r5
  FFF77C67  2B0C              ble.b   loc_FFF77C73  ; XREF OUT: 0xFFF77C73:loc_FFF77C73
  FFF77C69  F16708            bset    #7, 8[r6].b
  FFF77C6C  EF61              mov.l   r6, r1
  FFF77C6E  3937F2            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
  FFF77C71  2EE7              bra.b   loc_FFF77C58  ; XREF OUT: 0xFFF77C58:loc_FFF77C58
loc_FFF77C73:
  ; XREF IN: 0xFFF77C67(Code_Near_Jump)
  FFF77C73  B965              movu.w  8[r6], r5
  FFF77C75  7CA5              btst    #0Ah, r5
  FFF77C77  201B              beq.b   loc_FFF77C92  ; XREF OUT: 0xFFF77C92:loc_FFF77C92
  FFF77C79  7CB5              btst    #0Bh, r5
  FFF77C7B  15                beq.s   loc_FFF77C80  ; XREF OUT: 0xFFF77C80:loc_FFF77C80
  FFF77C7C  610B              cmp     #0, r11
  FFF77C7E  2114              bne.b   loc_FFF77C92  ; XREF OUT: 0xFFF77C92:loc_FFF77C92
loc_FFF77C80:
  ; XREF IN: 0xFFF77C7B(Code_Near_Jump)
  FFF77C80  EF61              mov.l   r6, r1
  FFF77C82  398AF3            bsr.w   sub_FFF7700C  ; XREF OUT: 0xFFF7700C:sub_FFF7700C
  FFF77C85  6101              cmp     #0, r1
  FFF77C87  20D1              beq.b   loc_FFF77C58  ; XREF OUT: 0xFFF77C58:loc_FFF77C58
  FFF77C89  FB1AFFB9          mov.l   #-4601h, r1
  FFF77C8D  610B              cmp     #0, r11
  FFF77C8F  18                bne.s   loc_FFF77C97  ; XREF OUT: 0xFFF77C97:loc_FFF77C97
  FFF77C90  2E17              bra.b   loc_FFF77CA7  ; XREF OUT: 0xFFF77CA7:loc_FFF77CA7
loc_FFF77C92:
  ; XREF IN: 0xFFF77C77(Code_Near_Jump), 0xFFF77C7E(Code_Near_Jump)
  FFF77C92  FD74C903          tst     #3, r9
  FFF77C96  16                beq.s   loc_FFF77C9C  ; XREF OUT: 0xFFF77C9C:loc_FFF77C9C
loc_FFF77C97:
  ; XREF IN: 0xFFF77C8F(Code_Near_Jump)
  FFF77C97  EF61              mov.l   r6, r1
  FFF77C99  39B1F5            bsr.w   sub_FFF7724A  ; XREF OUT: 0xFFF7724A:sub_FFF7724A
loc_FFF77C9C:
  ; XREF IN: 0xFFF77C61(Code_Near_Jump), 0xFFF77C96(Code_Near_Jump)
  FFF77C9C  EF76              mov.l   r7, r6
loc_FFF77C9E:
  ; XREF IN: 0xFFF77C5A(Code_Near_Jump)
  FFF77C9E  6106              cmp     #0, r6
  FFF77CA0  21BC              bne.b   loc_FFF77C5C  ; XREF OUT: 0xFFF77C5C:loc_FFF77C5C
  FFF77CA2  6601              mov.l   #0, r1
  FFF77CA4  3F6B06            rtsd    #18h, r6-r11
loc_FFF77CA7:
  ; XREF IN: 0xFFF77C90(Code_Near_Jump)
  FFF77CA7  3F6B06            rtsd    #18h, r6-r11
