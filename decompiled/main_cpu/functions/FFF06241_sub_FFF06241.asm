; ============================================================================
; Function: sub_FFF06241
; Address:  0xFFF06241 - 0xFFF062B6 (size=117 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06645 (sub_FFF0661A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFFFC1AF (sub_FFFFC1AF) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
; ============================================================================

sub_FFF06241:
  ; XREF IN: 0xFFF06645(Code_Near_Call)
  FFF06241  6E6A              pushm   r6-r10
  FFF06243  6080              sub     #8, sp
  FFF06245  6607              mov.l   #0, r7
  FFF06247  EF76              mov.l   r7, r6
  FFF06249  EF2A              mov.l   r2, r10
  FFF0624B  EF19              mov.l   r1, r9
  FFF0624D  6618              mov.l   #1, r8
loc_FFF0624F:
  ; XREF IN: 0xFFF062AF(Code_Near_Jump)
  FFF0624F  EF01              mov.l   sp, r1
  FFF06251  055E5F0F          bsr.a   sub_FFFFC1AF  ; XREF OUT: 0xFFFFC1AF:sub_FFFFC1AF
  FFF06255  6101              cmp     #0, r1
  FFF06257  215A              bne.b   loc_FFF062B1  ; XREF OUT: 0xFFF062B1:loc_FFF062B1
  FFF06259  6106              cmp     #0, r6
  FFF0625B  2010              beq.b   loc_FFF0626B  ; XREF OUT: 0xFFF0626B:loc_FFF0626B
  FFF0625D  6116              cmp     #1, r6
  FFF0625F  2016              beq.b   loc_FFF06275  ; XREF OUT: 0xFFF06275:loc_FFF06275
  FFF06261  6126              cmp     #2, r6
  FFF06263  201C              beq.b   loc_FFF0627F  ; XREF OUT: 0xFFF0627F:loc_FFF0627F
  FFF06265  6136              cmp     #3, r6
  FFF06267  2031              beq.b   loc_FFF06298  ; XREF OUT: 0xFFF06298:loc_FFF06298
  FFF06269  2E44              bra.b   loc_FFF062AD  ; XREF OUT: 0xFFF062AD:loc_FFF062AD
loc_FFF0626B:
  ; XREF IN: 0xFFF0625B(Code_Near_Jump)
  FFF0626B  5805              movu.b  8+var_8[sp], r5
  FFF0626D  6105              cmp     #0, r5
  FFF0626F  213E              bne.b   loc_FFF062AD  ; XREF OUT: 0xFFF062AD:loc_FFF062AD
  FFF06271  6601              mov.l   #0, r1
  FFF06273  2E1D              bra.b   loc_FFF06290  ; XREF OUT: 0xFFF06290:loc_FFF06290
loc_FFF06275:
  ; XREF IN: 0xFFF0625F(Code_Near_Jump)
  FFF06275  C009              mov.b   8+var_8[sp], [r9]
  FFF06277  580E              movu.b  8+var_8[sp], r14
  FFF06279  7E0E              not     r14
  FFF0627B  5BE1              movu.b  r14, r1
  FFF0627D  2E13              bra.b   loc_FFF06290  ; XREF OUT: 0xFFF06290:loc_FFF06290
loc_FFF0627F:
  ; XREF IN: 0xFFF06263(Code_Near_Jump)
  FFF0627F  C40004            mov.b   8+var_8[sp], 8+var_4[sp]
  FFF06282  5895              movu.b  [r9], r5
  FFF06284  7541AA            mov.l   #-56h, r1
  FFF06287  FC350504          xor     8+var_4[sp], r5
  FFF0628B  C395              mov.b   r5, [r9]
  FFF0628D  F8A45D            mov.b   #5Dh, [r10] ; ']'
loc_FFF06290:
  ; XREF IN: 0xFFF06273(Code_Near_Jump), 0xFFF0627D(Code_Near_Jump)
  FFF06290  05F05F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06294  6216              add     #1, r6
  FFF06296  2E15              bra.b   loc_FFF062AB  ; XREF OUT: 0xFFF062AB:loc_FFF062AB
loc_FFF06298:
  ; XREF IN: 0xFFF06267(Code_Near_Jump)
  FFF06298  6217              add     #1, r7
  FFF0629A  5B77              movu.b  r7, r7
  FFF0629C  6187              cmp     #8, r7
  FFF0629E  290F              blt.b   loc_FFF062AD  ; XREF OUT: 0xFFF062AD:loc_FFF062AD
  FFF062A0  7541AA            mov.l   #-56h, r1
  FFF062A3  05DD5F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF062A7  6216              add     #1, r6
  FFF062A9  6608              mov.l   #0, r8
loc_FFF062AB:
  ; XREF IN: 0xFFF06296(Code_Near_Jump)
  FFF062AB  5B66              movu.b  r6, r6
loc_FFF062AD:
  ; XREF IN: 0xFFF06269(Code_Near_Jump), 0xFFF0626F(Code_Near_Jump), 0xFFF0629E(Code_Near_Jump)
  FFF062AD  6146              cmp     #4, r6
  FFF062AF  29A0              blt.b   loc_FFF0624F  ; XREF OUT: 0xFFF0624F:loc_FFF0624F
loc_FFF062B1:
  ; XREF IN: 0xFFF06257(Code_Near_Jump)
  FFF062B1  EF81              mov.l   r8, r1
  FFF062B3  3F6A07            rtsd    #1Ch, r6-r10
