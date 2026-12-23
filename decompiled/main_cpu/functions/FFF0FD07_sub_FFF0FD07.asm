; ============================================================================
; Function: sub_FFF0FD07
; Address:  0xFFF0FD07 - 0xFFF0FD73 (size=108 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0FCBF (sub_FFF0FCB8) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF2C2D2 (sub_FFF2C2D2) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FD07:
  ; XREF IN: 0xFFF0FCBF(Code_Near_Call)
  FFF0FD07  7EA6              push.l  r6
  FFF0FD09  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF0FD0F  5C4F              movu.w  [r4], r15
  FFF0FD11  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF0FD17  FB321C1DF8FF      mov.l   #unk_FFF81D1C, r3  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF0FD1D  5C56              movu.w  [r5], r6
  FFF0FD1F  FDC5F1            shll    #5, r15, r1
  FFF0FD22  713518            add     #18h, r3, r5
  FFF0FD25  FEC154            movu.b  [r1, r5], r4
  FFF0FD28  4746              cmp     r4, r6
  FFF0FD2A  2846              bge.b   loc_FFF0FD70  ; XREF OUT: 0xFFF0FD70:loc_FFF0FD70
  FFF0FD2C  4B6F              add     r6, r15
  FFF0FD2E  5FF5              movu.w  r15, r5
  FFF0FD30  FDC554            shll    #5, r5, r4
  FFF0FD33  4B34              add     r3, r4
  FFF0FD35  454619            cmp     19h[r4], r6
  FFF0FD38  14                beq.s   loc_FFF0FD3C  ; XREF OUT: 0xFFF0FD3C:loc_FFF0FD3C
  FFF0FD39  FF2431            add     r3, r1, r4
loc_FFF0FD3C:
  ; XREF IN: 0xFFF0FD38(Code_Near_Jump)
  FFF0FD3C  B1C1              movu.b  6[r4], r1
  FFF0FD3E  397810            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FD41  397810            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FD44  39AA10            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FD47  6101              cmp     #0, r1
  FFF0FD49  2027              beq.b   loc_FFF0FD70  ; XREF OUT: 0xFFF0FD70:loc_FFF0FD70
  FFF0FD4B  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FD51  F457              btst    #7, [r5].b
  FFF0FD53  FCDB12            scgeu.l r1
  FFF0FD56  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FD5C  5852              movu.b  [r5], r2
  FFF0FD5E  0574C501          bsr.a   sub_FFF2C2D2  ; XREF OUT: 0xFFF2C2D2:sub_FFF2C2D2
  FFF0FD62  6101              cmp     #0, r1
  FFF0FD64  1C                bne.s   loc_FFF0FD68  ; XREF OUT: 0xFFF0FD68:loc_FFF0FD68
  FFF0FD65  3980F6            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FD68:
  ; XREF IN: 0xFFF0FD64(Code_Near_Jump)
  FFF0FD68  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FD6E  F054              bset    #4, [r5].b
loc_FFF0FD70:
  ; XREF IN: 0xFFF0FD2A(Code_Near_Jump), 0xFFF0FD49(Code_Near_Jump)
  FFF0FD70  3F6601            rtsd    #4, r6-r6
