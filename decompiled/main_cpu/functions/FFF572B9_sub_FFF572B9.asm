; ============================================================================
; Function: sub_FFF572B9
; Address:  0xFFF572B9 - 0xFFF57360 (size=167 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5784E (sub_FFF4C9CA) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF57275 (sub_FFF57275) [Code_Near_Call]
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF571E9 (sub_FFF571E9) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF57094 (sub_FFF57094) [Code_Near_Call]
;   -> 0xFFF5720E (sub_FFF5720E) [Code_Near_Call]
;   -> 0xFFF5721B (sub_FFF5721B) [Code_Near_Call]
; ============================================================================

sub_FFF572B9:
  ; XREF IN: 0xFFF5784E(Code_Near_Call)
  FFF572B9  6E67              pushm   r6-r7
  FFF572BB  60C0              sub     #0Ch, sp
  FFF572BD  6607              mov.l   #0, r7
  FFF572BF  39B6FF            bsr.w   sub_FFF57275  ; XREF OUT: 0xFFF57275:sub_FFF57275
  FFF572C2  EF76              mov.l   r7, r6
  FFF572C4  6101              cmp     #0, r1
  FFF572C6  200C              beq.b   loc_FFF572D2  ; XREF OUT: 0xFFF572D2:loc_FFF572D2
  FFF572C8  6605              mov.l   #0, r5
  FFF572CA  9105              mov.w   r5, 0Ch+var_4[sp]
  FFF572CC  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF572CE  9085              mov.w   r5, 0Ch+var_8[sp]
  FFF572D0  2E39              bra.b   loc_FFF57309  ; XREF OUT: 0xFFF57309:loc_FFF57309
loc_FFF572D2:
  ; XREF IN: 0xFFF572C6(Code_Near_Jump)
  FFF572D2  392FFF            bsr.w   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF572D5  9101              mov.w   r1, 0Ch+var_4[sp]
  FFF572D7  3912FF            bsr.w   sub_FFF571E9  ; XREF OUT: 0xFFF571E9:sub_FFF571E9
  FFF572DA  C301              mov.b   r1, 0Ch+var_C[sp]
  FFF572DC  B901              movu.w  0Ch+var_4[sp], r1
  FFF572DE  9081              mov.w   r1, 0Ch+var_8[sp]
  FFF572E0  05A21900          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF572E4  6101              cmp     #0, r1
  FFF572E6  2123              bne.b   loc_FFF57309  ; XREF OUT: 0xFFF57309:loc_FFF57309
  FFF572E8  6040              sub     #4, sp
  FFF572EA  F80501            mov.w   #1, 10h+var_10[sp]
  FFF572ED  710304            add     #10h+var_C, sp, r3
  FFF572F0  710208            add     #10h+var_8, sp, r2
  FFF572F3  71010C            add     #10h+var_4, sp, r1
  FFF572F6  6614              mov.l   #1, r4
  FFF572F8  399CFD            bsr.w   sub_FFF57094  ; XREF OUT: 0xFFF57094:sub_FFF57094
  FFF572FB  6240              add     #4, sp
  FFF572FD  B883              movu.w  0Ch+var_8[sp], r3
  FFF572FF  EF16              mov.l   r1, r6
  FFF57301  06C50304          cmp     0Ch+var_4[sp].uw, r3
  FFF57305  14                beq.s   loc_FFF57309  ; XREF OUT: 0xFFF57309:loc_FFF57309
  FFF57306  9103              mov.w   r3, 0Ch+var_4[sp]
  FFF57308  0D                bra.s   loc_FFF5730D  ; XREF OUT: 0xFFF5730D:loc_FFF5730D
loc_FFF57309:
  ; XREF IN: 0xFFF572D0(Code_Near_Jump), 0xFFF572E6(Code_Near_Jump), 0xFFF57305(Code_Near_Jump)
  FFF57309  6116              cmp     #1, r6
  FFF5730B  2019              beq.b   loc_FFF57324  ; XREF OUT: 0xFFF57324:loc_FFF57324
loc_FFF5730D:
  ; XREF IN: 0xFFF57308(Code_Near_Jump)
  FFF5730D  6040              sub     #4, sp
  FFF5730F  F80500            mov.w   #0, 10h+var_10[sp]
  FFF57312  710304            add     #10h+var_C, sp, r3
  FFF57315  710208            add     #10h+var_8, sp, r2
  FFF57318  71010C            add     #10h+var_4, sp, r1
  FFF5731B  6614              mov.l   #1, r4
  FFF5731D  3977FD            bsr.w   sub_FFF57094  ; XREF OUT: 0xFFF57094:sub_FFF57094
  FFF57320  6240              add     #4, sp
  FFF57322  EF16              mov.l   r1, r6
loc_FFF57324:
  ; XREF IN: 0xFFF5730B(Code_Near_Jump)
  FFF57324  6116              cmp     #1, r6
  FFF57326  201D              beq.b   loc_FFF57343  ; XREF OUT: 0xFFF57343:loc_FFF57343
  FFF57328  D5000204          mov.w   0Ch+var_8[sp], 0Ch+var_4[sp]
  FFF5732C  6040              sub     #4, sp
  FFF5732E  F80501            mov.w   #1, 10h+var_10[sp]
  FFF57331  710304            add     #10h+var_C, sp, r3
  FFF57334  710208            add     #10h+var_8, sp, r2
  FFF57337  71010C            add     #10h+var_4, sp, r1
  FFF5733A  6614              mov.l   #1, r4
  FFF5733C  3958FD            bsr.w   sub_FFF57094  ; XREF OUT: 0xFFF57094:sub_FFF57094
  FFF5733F  6240              add     #4, sp
  FFF57341  EF16              mov.l   r1, r6
loc_FFF57343:
  ; XREF IN: 0xFFF57326(Code_Near_Jump)
  FFF57343  6116              cmp     #1, r6
  FFF57345  210C              bne.b   loc_FFF57351  ; XREF OUT: 0xFFF57351:loc_FFF57351
  FFF57347  B901              movu.w  0Ch+var_4[sp], r1
  FFF57349  39C5FE            bsr.w   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
  FFF5734C  39CFFE            bsr.w   sub_FFF5721B  ; XREF OUT: 0xFFF5721B:sub_FFF5721B
  FFF5734F  2E0C              bra.b   loc_FFF5735B  ; XREF OUT: 0xFFF5735B:loc_FFF5735B
loc_FFF57351:
  ; XREF IN: 0xFFF57345(Code_Near_Jump)
  FFF57351  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF57356  39B8FE            bsr.w   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
  FFF57359  6617              mov.l   #1, r7
loc_FFF5735B:
  ; XREF IN: 0xFFF5734F(Code_Near_Jump)
  FFF5735B  EF71              mov.l   r7, r1
  FFF5735D  3F6705            rtsd    #14h, r6-r7
