; ============================================================================
; Function: sub_FFF121E0
; Address:  0xFFF121E0 - 0xFFF12284 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11E30 (sub_FFF11D3E) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4FA86 (sub_FFF4FA86) [Code_Near_Call]
;   -> 0xFFF5AE5E (sub_FFF5AE5E) [Code_Near_Call]
;   -> 0xFFF4D361 (sub_FFF4D361) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF28039 (sub_FFF28039) [Code_Near_Call]
;   -> 0xFFF12323 (sub_FFF12323) [Code_Near_Call]
; ============================================================================

sub_FFF121E0:
  ; XREF IN: 0xFFF11E30(Code_Near_Call)
  FFF121E0  7EA6              push.l  r6
  FFF121E2  7100E8            add     #-18h, sp, sp
  FFF121E5  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF121EB  F55689            btst    #6, 89h[r5].b
  FFF121EE  3A9300            beq.w   loc_FFF12281  ; XREF OUT: 0xFFF12281:loc_FFF12281
  FFF121F1  0595D803          bsr.a   sub_FFF4FA86  ; XREF OUT: 0xFFF4FA86:sub_FFF4FA86
  FFF121F5  E301              mov.l   r1, 18h+var_18[sp]
  FFF121F7  5804              movu.b  18h+var_18[sp], r4
  FFF121F9  6104              cmp     #0, r4
  FFF121FB  3A8600            beq.w   loc_FFF12281  ; XREF OUT: 0xFFF12281:loc_FFF12281
  FFF121FE  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12204  F15E89            bclr    #6, 89h[r5].b
  FFF12207  6114              cmp     #1, r4
  FFF12209  211A              bne.b   loc_FFF12223  ; XREF OUT: 0xFFF12223:loc_FFF12223
  FFF1220B  710104            add     #18h+var_14, sp, r1
  FFF1220E  754312            mov.l   #12h, r3
  FFF12211  754220            mov.l   #20h, r2 ; ' '
  FFF12214  7F88              sstr.b
  FFF12216  B80D              movu.w  18h+var_16[sp], r5
  FFF12218  710104            add     #18h+var_14, sp, r1
  FFF1221B  5B52              movu.b  r5, r2
  FFF1221D  05418C04          bsr.a   sub_FFF5AE5E  ; XREF OUT: 0xFFF5AE5E:sub_FFF5AE5E
  FFF12221  2E1A              bra.b   loc_FFF1223B  ; XREF OUT: 0xFFF1223B:loc_FFF1223B
loc_FFF12223:
  ; XREF IN: 0xFFF12209(Code_Near_Jump)
  FFF12223  6124              cmp     #2, r4
  FFF12225  215C              bne.b   loc_FFF12281  ; XREF OUT: 0xFFF12281:loc_FFF12281
  FFF12227  710104            add     #18h+var_14, sp, r1
  FFF1222A  754312            mov.l   #12h, r3
  FFF1222D  754220            mov.l   #20h, r2 ; ' '
  FFF12230  7F88              sstr.b
  FFF12232  B80A              movu.w  18h+var_16[sp], r2
  FFF12234  710104            add     #18h+var_14, sp, r1
  FFF12237  052AB103          bsr.a   sub_FFF4D361  ; XREF OUT: 0xFFF4D361:sub_FFF4D361
loc_FFF1223B:
  ; XREF IN: 0xFFF12221(Code_Near_Jump)
  FFF1223B  05E69B01          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF1223F  EF13              mov.l   r1, r3
  FFF12241  710104            add     #18h+var_14, sp, r1
  FFF12244  754212            mov.l   #12h, r2
  FFF12247  05409100          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF1224B  711600            add     #0, r1, r6
  FFF1224E  201C              beq.b   loc_FFF1226A  ; XREF OUT: 0xFFF1226A:loc_FFF1226A
  FFF12250  710204            add     #18h+var_14, sp, r2
  FFF12253  FB12AA2C0000      mov.l   #byte_2CAA, r1  ; XREF OUT: 0x00002CAA:byte_2CAA
  FFF12259  EF63              mov.l   r6, r3
  FFF1225B  05DE5D01          bsr.a   sub_FFF28039  ; XREF OUT: 0xFFF28039:sub_FFF28039
  FFF1225F  6226              add     #2, r6
  FFF12261  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12267  C74688            mov.b   r6, 88h[r4]
loc_FFF1226A:
  ; XREF IN: 0xFFF1224E(Code_Near_Jump)
  FFF1226A  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12270  B0C5              movu.b  2[r4], r5
  FFF12272  6125              cmp     #2, r5
  FFF12274  210D              bne.b   loc_FFF12281  ; XREF OUT: 0xFFF12281:loc_FFF12281
  FFF12276  39AD00            bsr.w   sub_FFF12323  ; XREF OUT: 0xFFF12323:sub_FFF12323
  FFF12279  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1227F  F054              bset    #4, [r5].b
loc_FFF12281:
  ; XREF IN: 0xFFF121EE(Code_Near_Jump), 0xFFF121FB(Code_Near_Jump), 0xFFF12225(Code_Near_Jump), 0xFFF12274(Code_Near_Jump)
  FFF12281  3F6607            rtsd    #1Ch, r6-r6
