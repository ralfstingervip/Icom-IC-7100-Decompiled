; ============================================================================
; Function: sub_FFF50320
; Address:  0xFFF50320 - 0xFFF5038E (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFAE (sub_FFF1B9B1) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF502D9 (sub_FFF502D9) [Code_Near_Call]
;   -> 0xFFF502C1 (sub_FFF502C1) [Code_Near_Call]
;   -> 0xFFF502BD (sub_FFF502BD) [Code_Near_Call]
;   -> 0xFFF50306 (sub_FFF50306) [Code_Near_Call]
;   -> 0xFFF50431 (sub_FFF50431) [Code_Near_Call]
;   -> 0xFFF5285B (sub_FFF5285B) [Code_Near_Call]
;   -> 0xFFF52999 (sub_FFF52999) [Code_Near_Call]
;   -> 0xFFF4FEBC (sub_FFF4FEBC) [Code_Near_Call]
;   -> 0xFFF4FF8F (sub_FFF4FF8F) [Code_Near_Call]
;   -> 0xFFF54F43 (sub_FFF54F43) [Code_Near_Call]
;   -> 0xFFF4FED7 (sub_FFF4FED7) [Code_Near_Call]
;   -> 0xFFF503AE (sub_FFF503AE) [Code_Near_Call]
; ============================================================================

sub_FFF50320:
  ; XREF IN: 0xFFF1BFAE(Code_Near_Call)
  FFF50320  39B9FF            bsr.w   sub_FFF502D9  ; XREF OUT: 0xFFF502D9:sub_FFF502D9
  FFF50323  399EFF            bsr.w   sub_FFF502C1  ; XREF OUT: 0xFFF502C1:sub_FFF502C1
  FFF50326  3997FF            bsr.w   sub_FFF502BD  ; XREF OUT: 0xFFF502BD:sub_FFF502BD
  FFF50329  39DDFF            bsr.w   sub_FFF50306  ; XREF OUT: 0xFFF50306:sub_FFF50306
  FFF5032C  390501            bsr.w   sub_FFF50431  ; XREF OUT: 0xFFF50431:sub_FFF50431
  FFF5032F  052C2500          bsr.a   sub_FFF5285B  ; XREF OUT: 0xFFF5285B:sub_FFF5285B
  FFF50333  05662600          bsr.a   sub_FFF52999  ; XREF OUT: 0xFFF52999:sub_FFF52999
  FFF50337  3985FB            bsr.w   sub_FFF4FEBC  ; XREF OUT: 0xFFF4FEBC:sub_FFF4FEBC
  FFF5033A  6101              cmp     #0, r1
  FFF5033C  16                beq.s   loc_FFF50342  ; XREF OUT: 0xFFF50342:loc_FFF50342
  FFF5033D  6612              mov.l   #1, r2
  FFF5033F  EF21              mov.l   r2, r1
  FFF50341  0D                bra.s   loc_FFF50346  ; XREF OUT: 0xFFF50346:loc_FFF50346
loc_FFF50342:
  ; XREF IN: 0xFFF5033C(Code_Near_Jump)
  FFF50342  6602              mov.l   #0, r2
  FFF50344  6611              mov.l   #1, r1
loc_FFF50346:
  ; XREF IN: 0xFFF50341(Code_Near_Jump)
  FFF50346  3949FC            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF50349  6602              mov.l   #0, r2
  FFF5034B  6621              mov.l   #2, r1
  FFF5034D  3942FC            bsr.w   sub_FFF4FF8F  ; XREF OUT: 0xFFF4FF8F:sub_FFF4FF8F
  FFF50350  05F34B00          bsr.a   sub_FFF54F43  ; XREF OUT: 0xFFF54F43:sub_FFF54F43
  FFF50354  FB5217E90000      mov.l   #byte_E917, r5  ; XREF OUT: 0x0000E917:byte_E917
  FFF5035A  C351              mov.b   r1, [r5]
  FFF5035C  397BFB            bsr.w   sub_FFF4FED7  ; XREF OUT: 0xFFF4FED7:sub_FFF4FED7
  FFF5035F  FB4220C30000      mov.l   #byte_C320, r4  ; XREF OUT: 0x0000C320:byte_C320
  FFF50365  5845              movu.b  [r4], r5
  FFF50367  6125              cmp     #2, r5
  FFF50369  1E                bne.s   loc_FFF5036F  ; XREF OUT: 0xFFF5036F:loc_FFF5036F
  FFF5036A  6612              mov.l   #1, r2
  FFF5036C  EF21              mov.l   r2, r1
  FFF5036E  0A                bra.s   loc_FFF50378  ; XREF OUT: 0xFFF50378:loc_FFF50378
loc_FFF5036F:
  ; XREF IN: 0xFFF50369(Code_Near_Jump)
  FFF5036F  B04D              movu.b  1[r4], r5
  FFF50371  6125              cmp     #2, r5
  FFF50373  18                bne.s   loc_FFF5037B  ; XREF OUT: 0xFFF5037B:loc_FFF5037B
  FFF50374  6612              mov.l   #1, r2
  FFF50376  6621              mov.l   #2, r1
loc_FFF50378:
  ; XREF IN: 0xFFF5036E(Code_Near_Jump)
  FFF50378  393600            bsr.w   sub_FFF503AE  ; XREF OUT: 0xFFF503AE:sub_FFF503AE
loc_FFF5037B:
  ; XREF IN: 0xFFF50373(Code_Near_Jump)
  FFF5037B  6605              mov.l   #0, r5
  FFF5037D  FB4218E90000      mov.l   #byte_E918, r4  ; XREF OUT: 0x0000E918:byte_E918
  FFF50383  C345              mov.b   r5, [r4]
  FFF50385  FB4219E90000      mov.l   #byte_E919, r4  ; XREF OUT: 0x0000E919:byte_E919
  FFF5038B  C345              mov.b   r5, [r4]
  FFF5038D  02                rts
