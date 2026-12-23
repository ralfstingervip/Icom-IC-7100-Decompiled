; ============================================================================
; Function: sub_FFF68590
; Address:  0xFFF68590 - 0xFFF685EB (size=91 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF67713 (sub_FFF6760A) [Code_Near_Call]
;   <- 0xFFF6774F (sub_FFF6760A) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF6635F (sub_FFF6635F) [Code_Near_Call]
;   -> 0xFFF669EB (sub_FFF669EB) [Code_Near_Call]
; ============================================================================

sub_FFF68590:
  ; XREF IN: 0xFFF67713(Code_Near_Call), 0xFFF6774F(Code_Near_Jump)
  FFF68590  7EA6              push.l  r6
  FFF68592  39CDDD            bsr.w   sub_FFF6635F  ; XREF OUT: 0xFFF6635F:sub_FFF6635F
  FFF68595  6606              mov.l   #0, r6
  FFF68597  6101              cmp     #0, r1
  FFF68599  203B              beq.b   loc_FFF685D4  ; XREF OUT: 0xFFF685D4:loc_FFF685D4
  FFF6859B  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF685A1  5845              movu.b  [r4], r5
  FFF685A3  6145              cmp     #4, r5
  FFF685A5  16                beq.s   loc_FFF685AB  ; XREF OUT: 0xFFF685AB:loc_FFF685AB
  FFF685A6  6616              mov.l   #1, r6
  FFF685A8  6135              cmp     #3, r5
  FFF685AA  1B                bne.s   loc_FFF685AD  ; XREF OUT: 0xFFF685AD:loc_FFF685AD
loc_FFF685AB:
  ; XREF IN: 0xFFF685A5(Code_Near_Jump)
  FFF685AB  6606              mov.l   #0, r6
loc_FFF685AD:
  ; XREF IN: 0xFFF685AA(Code_Near_Jump)
  FFF685AD  FB52D01A0100      mov.l   #byte_11AD0, r5  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF685B3  B059              movu.b  1[r5], r1
  FFF685B5  3936E4            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF685B8  6106              cmp     #0, r6
  FFF685BA  2118              bne.b   loc_FFF685D2  ; XREF OUT: 0xFFF685D2:loc_FFF685D2
  FFF685BC  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF685C2  5845              movu.b  [r4], r5
  FFF685C4  6105              cmp     #0, r5
  FFF685C6  200C              beq.b   loc_FFF685D2  ; XREF OUT: 0xFFF685D2:loc_FFF685D2
  FFF685C8  6101              cmp     #0, r1
  FFF685CA  10                beq.s   loc_FFF685D2  ; XREF OUT: 0xFFF685D2:loc_FFF685D2
  FFF685CB  B095              movu.b  2[r1], r5
  FFF685CD  6616              mov.l   #1, r6
  FFF685CF  6105              cmp     #0, r5
  FFF685D1  1B                bne.s   loc_FFF685D4  ; XREF OUT: 0xFFF685D4:loc_FFF685D4
loc_FFF685D2:
  ; XREF IN: 0xFFF685BA(Code_Near_Jump), 0xFFF685C6(Code_Near_Jump), 0xFFF685CA(Code_Near_Jump)
  FFF685D2  6626              mov.l   #2, r6
loc_FFF685D4:
  ; XREF IN: 0xFFF68599(Code_Near_Jump), 0xFFF685D1(Code_Near_Jump)
  FFF685D4  FB32381C0100      mov.l   #byte_11C38, r3  ; XREF OUT: 0x00011C38:byte_11C38
  FFF685DA  4436              cmp     [r3], r6
  FFF685DC  200C              beq.b   loc_FFF685E8  ; XREF OUT: 0xFFF685E8:loc_FFF685E8
  FFF685DE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF685E4  F054              bset    #4, [r5].b
  FFF685E6  C336              mov.b   r6, [r3]
loc_FFF685E8:
  ; XREF IN: 0xFFF685DC(Code_Near_Jump)
  FFF685E8  3F6601            rtsd    #4, r6-r6
