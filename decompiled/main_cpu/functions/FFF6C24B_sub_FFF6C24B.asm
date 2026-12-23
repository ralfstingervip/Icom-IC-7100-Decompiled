; ============================================================================
; Function: sub_FFF6C24B
; Address:  0xFFF6C24B - 0xFFF6C2C9 (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C38B (sub_FFF6C319) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF6C24B:
  ; XREF IN: 0xFFF6C38B(Code_Near_Call)
  FFF6C24B  6E69              pushm   r6-r9
  FFF6C24D  7100F0            add     #-10h, sp, sp
  FFF6C250  5825              movu.b  [r2], r5
  FFF6C252  EF27              mov.l   r2, r7
  FFF6C254  EF18              mov.l   r1, r8
  FFF6C256  EF39              mov.l   r3, r9
  FFF6C258  6601              mov.l   #0, r1
  FFF6C25A  755531            cmp     #31h, r5 ; '1'
  FFF6C25D  2A69              bgt.b   loc_FFF6C2C6  ; XREF OUT: 0xFFF6C2C6:loc_FFF6C2C6
  FFF6C25F  B07D              movu.b  1[r7], r5
  FFF6C261  755512            cmp     #12h, r5
  FFF6C264  2A62              bgt.b   loc_FFF6C2C6  ; XREF OUT: 0xFFF6C2C6:loc_FFF6C2C6
  FFF6C266  B0F5              movu.b  2[r7], r5
  FFF6C268  755599            cmp     #-67h, r5
  FFF6C26B  2A5B              bgt.b   loc_FFF6C2C6  ; XREF OUT: 0xFFF6C2C6:loc_FFF6C2C6
  FFF6C26D  FB222DF5F9FF      mov.l   #unk_FFF9F52D, r2  ; XREF OUT: 0xFFF9F52D:unk_FFF9F52D
  FFF6C273  EF01              mov.l   sp, r1
  FFF6C275  66F3              mov.l   #0Fh, r3
  FFF6C277  7F8F              smovf
  FFF6C279  5B99              movu.b  r9, r9
  FFF6C27B  FD745902          min     #2, r9
  FFF6C27F  5B95              movu.b  r9, r5
  FFF6C281  6355              mul     #5, r5
  FFF6C283  FF2605            add     sp, r5, r6
  FFF6C286  B0E1              movu.b  2[r6], r1
  FFF6C288  FB42C0F2F9FF      mov.l   #a20_1, r4; "20"  ; XREF OUT: 0xFFF9F2C0:a20_1
  FFF6C28E  4B81              add     r8, r1
  FFF6C290  D041              mov.w   [r4], [r1]
  FFF6C292  717202            add     #2, r7, r2
  FFF6C295  6221              add     #2, r1
  FFF6C297  6613              mov.l   #1, r3
  FFF6C299  0539EAFA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C29D  EF81              mov.l   r8, r1
  FFF6C29F  496101            add     1[r6], r1
  FFF6C2A2  717201            add     #1, r7, r2
  FFF6C2A5  6613              mov.l   #1, r3
  FFF6C2A7  052BEAFA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C2AB  EF81              mov.l   r8, r1
  FFF6C2AD  4861              add     [r6], r1
  FFF6C2AF  EF72              mov.l   r7, r2
  FFF6C2B1  6613              mov.l   #1, r3
  FFF6C2B3  051FEAFA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C2B7  B0ED              movu.b  3[r6], r5
  FFF6C2B9  75442F            mov.l   #2Fh, r4 ; '/'
  FFF6C2BC  FE0584            mov.b   r4, [r5, r8]
  FFF6C2BF  B165              movu.b  4[r6], r5
  FFF6C2C1  66A1              mov.l   #0Ah, r1
  FFF6C2C3  FE0584            mov.b   r4, [r5, r8]
loc_FFF6C2C6:
  ; XREF IN: 0xFFF6C25D(Code_Near_Jump), 0xFFF6C264(Code_Near_Jump), 0xFFF6C26B(Code_Near_Jump)
  FFF6C2C6  3F6908            rtsd    #20h, r6-r9
