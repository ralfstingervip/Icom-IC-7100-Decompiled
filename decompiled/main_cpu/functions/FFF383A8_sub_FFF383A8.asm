; ============================================================================
; Function: sub_FFF383A8
; Address:  0xFFF383A8 - 0xFFF383DE (size=54 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
; ============================================================================

sub_FFF383A8:
  ; XREF IN: 0xFFF8040C(Data_Offset)
  FFF383A8  7EA6              push.l  r6
  FFF383AA  EF16              mov.l   r1, r6
  FFF383AC  FB127A83F3FF      mov.l   #sub_FFF3837A, r1  ; XREF OUT: 0xFFF3837A:sub_FFF3837A
  FFF383B2  39AAF1            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF383B5  0513EAFF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF383B9  6101              cmp     #0, r1
  FFF383BB  211B              bne.b   loc_FFF383D6  ; XREF OUT: 0xFFF383D6:loc_FFF383D6
  FFF383BD  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF383C3  F55732            btst    #7, 32h[r5].b
  FFF383C6  2010              beq.b   loc_FFF383D6  ; XREF OUT: 0xFFF383D6:loc_FFF383D6
  FFF383C8  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF383CE  F5564A            btst    #6, 4Ah[r5].b
  FFF383D1  15                beq.s   loc_FFF383D6  ; XREF OUT: 0xFFF383D6:loc_FFF383D6
  FFF383D2  F86402            mov.b   #2, [r6]
  FFF383D5  0C                bra.s   loc_FFF383D9  ; XREF OUT: 0xFFF383D9:loc_FFF383D9
loc_FFF383D6:
  ; XREF IN: 0xFFF383BB(Code_Near_Jump), 0xFFF383C6(Code_Near_Jump), 0xFFF383D1(Code_Near_Jump)
  FFF383D6  F86401            mov.b   #1, [r6]
loc_FFF383D9:
  ; XREF IN: 0xFFF383D5(Code_Near_Jump)
  FFF383D9  6611              mov.l   #1, r1
  FFF383DB  3F6601            rtsd    #4, r6-r6
