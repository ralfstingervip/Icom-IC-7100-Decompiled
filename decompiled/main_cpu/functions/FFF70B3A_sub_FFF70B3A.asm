; ============================================================================
; Function: sub_FFF70B3A
; Address:  0xFFF70B3A - 0xFFF70CA4 (size=362 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70F56 (sub_FFF70EF6) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF70DB3 (sub_FFF70DB3) [Code_Near_Call]
;   -> 0xFFF71111 (sub_FFF71111) [Code_Near_Call]
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF70DDD (sub_FFF70DDD) [Code_Near_Call]
;   -> 0xFFF71066 (sub_FFF71066) [Code_Near_Call]
;   -> 0xFFF70FBB (sub_FFF70FBB) [Code_Near_Call]
;   -> 0xFFF70DE3 (sub_FFF70DE3) [Code_Near_Call]
;   -> 0xFFF70CA4 (sub_FFF70CA4) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70B3A:
  ; XREF IN: 0xFFF70F56(Code_Near_Call)
  FFF70B3A  6E6A              pushm   r6-r10
  FFF70B3C  754440            mov.l   #40h, r4 ; '@'
  FFF70B3F  5B19              movu.b  r1, r9
  FFF70B41  6613              mov.l   #1, r3
  FFF70B43  6602              mov.l   #0, r2
  FFF70B45  EF41              mov.l   r4, r1
  FFF70B47  05A5F8FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70B4B  711600            add     #0, r1, r6
  FFF70B4E  280B              bge.b   loc_FFF70B59  ; XREF OUT: 0xFFF70B59:loc_FFF70B59
  FFF70B50  FB1200B5A0C0      mov.l   #-3F5F4B00h, r1
  FFF70B56  382901            bra.w   loc_FFF70C7F  ; XREF OUT: 0xFFF70C7F:loc_FFF70C7F
loc_FFF70B59:
  ; XREF IN: 0xFFF70B4E(Code_Near_Jump)
  FFF70B59  055A0200          bsr.a   sub_FFF70DB3  ; XREF OUT: 0xFFF70DB3:sub_FFF70DB3
  FFF70B5D  EF1A              mov.l   r1, r10
  FFF70B5F  6607              mov.l   #0, r7
  FFF70B61  6111              cmp     #1, r1
  FFF70B63  1F                bne.s   loc_FFF70B6A  ; XREF OUT: 0xFFF70B6A:loc_FFF70B6A
  FFF70B64  FB7200000040      mov.l   #40000000h, r7
loc_FFF70B6A:
  ; XREF IN: 0xFFF70B63(Code_Near_Jump)
  FFF70B6A  FB12D32B0100      mov.l   #byte_12BD3, r1  ; XREF OUT: 0x00012BD3:byte_12BD3
  FFF70B70  FDC294            shll    #2, r9, r4
  FFF70B73  4B41              add     r4, r1
  FFF70B75  EF18              mov.l   r1, r8
  FFF70B77  059A0500          bsr.a   sub_FFF71111  ; XREF OUT: 0xFFF71111:sub_FFF71111
  FFF70B7B  FB6A0002          mov.l   #200h, r6
loc_FFF70B7F:
  ; XREF IN: 0xFFF70BD9(Code_Near_Jump)
  FFF70B7F  6614              mov.l   #1, r4
  FFF70B81  EF43              mov.l   r4, r3
  FFF70B83  6602              mov.l   #0, r2
  FFF70B85  754177            mov.l   #77h, r1 ; 'w'
  FFF70B88  0564F8FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70B8C  6101              cmp     #0, r1
  FFF70B8E  2925              blt.b   loc_FFF70BB3  ; XREF OUT: 0xFFF70BB3:loc_FFF70BB3
  FFF70B90  EF71              mov.l   r7, r1
  FFF70B92  05E1FDFF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF70B96  6614              mov.l   #1, r4
  FFF70B98  EF12              mov.l   r1, r2
  FFF70B9A  EF43              mov.l   r4, r3
  FFF70B9C  754169            mov.l   #69h, r1 ; 'i'
  FFF70B9F  054DF8FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70BA3  6101              cmp     #0, r1
  FFF70BA5  290E              blt.b   loc_FFF70BB3  ; XREF OUT: 0xFFF70BB3:loc_FFF70BB3
  FFF70BA7  FB42AB2B0100      mov.l   #byte_12BAB, r4  ; XREF OUT: 0x00012BAB:byte_12BAB
  FFF70BAD  5845              movu.b  [r4], r5
  FFF70BAF  6105              cmp     #0, r5
  FFF70BB1  202A              beq.b   loc_FFF70BDB  ; XREF OUT: 0xFFF70BDB:loc_FFF70BDB
loc_FFF70BB3:
  ; XREF IN: 0xFFF70B8E(Code_Near_Jump), 0xFFF70BA5(Code_Near_Jump)
  FFF70BB3  FB1A340C          mov.l   #0C34h, r1
  FFF70BB7  05BBF7FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70BBB  FB1A340C          mov.l   #0C34h, r1
  FFF70BBF  05B3F7FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70BC3  FB1A340C          mov.l   #0C34h, r1
  FFF70BC7  6016              sub     #1, r6
  FFF70BC9  05A9F7FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70BCD  FB1A340C          mov.l   #0C34h, r1
  FFF70BD1  5F66              movu.w  r6, r6
  FFF70BD3  059FF7FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70BD7  6106              cmp     #0, r6
  FFF70BD9  2AA6              bgt.b   loc_FFF70B7F  ; XREF OUT: 0xFFF70B7F:loc_FFF70B7F
loc_FFF70BDB:
  ; XREF IN: 0xFFF70BB1(Code_Near_Jump)
  FFF70BDB  FB1200DCA0C0      mov.l   #-3F5F2400h, r1
  FFF70BE1  6106              cmp     #0, r6
  FFF70BE3  3AAF00            beq.w   loc_FFF70C92  ; XREF OUT: 0xFFF70C92:loc_FFF70C92
  FFF70BE6  EF81              mov.l   r8, r1
  FFF70BE8  05290500          bsr.a   sub_FFF71111  ; XREF OUT: 0xFFF71111:sub_FFF71111
  FFF70BEC  6101              cmp     #0, r1
  FFF70BEE  280B              bge.b   loc_FFF70BF9  ; XREF OUT: 0xFFF70BF9:loc_FFF70BF9
  FFF70BF0  FB1200E2A0C0      mov.l   #-3F5F1E00h, r1
  FFF70BF6  389C00            bra.w   loc_FFF70C92  ; XREF OUT: 0xFFF70C92:loc_FFF70C92
loc_FFF70BF9:
  ; XREF IN: 0xFFF70BEE(Code_Near_Jump)
  FFF70BF9  5881              movu.b  [r8], r1
  FFF70BFB  05E20100          bsr.a   sub_FFF70DDD  ; XREF OUT: 0xFFF70DDD:sub_FFF70DDD
  FFF70BFF  EF18              mov.l   r1, r8
  FFF70C01  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF70C06  6631              mov.l   #3, r1
  FFF70C08  3C5100            mov.b   #0, 1[r5]
  FFF70C0B  0567F7FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70C0F  FDC497            shll    #4, r9, r7
  FFF70C12  FB12C32B0100      mov.l   #byte_12BC3, r1  ; XREF OUT: 0x00012BC3:byte_12BC3
  FFF70C18  4B71              add     r7, r1
  FFF70C1A  054C0400          bsr.a   sub_FFF71066  ; XREF OUT: 0xFFF71066:sub_FFF71066
  FFF70C1E  711600            add     #0, r1, r6
  FFF70C21  280A              bge.b   loc_FFF70C2B  ; XREF OUT: 0xFFF70C2B:loc_FFF70C2B
  FFF70C23  FB1200F4A0C0      mov.l   #-3F5F0C00h, r1
  FFF70C29  2E56              bra.b   loc_FFF70C7F  ; XREF OUT: 0xFFF70C7F:loc_FFF70C7F
loc_FFF70C2B:
  ; XREF IN: 0xFFF70C21(Code_Near_Jump)
  FFF70C2B  FB12B32B0100      mov.l   #byte_12BB3, r1  ; XREF OUT: 0x00012BB3:byte_12BB3
  FFF70C31  4B71              add     r7, r1
  FFF70C33  EF17              mov.l   r1, r7
  FFF70C35  05860300          bsr.a   sub_FFF70FBB  ; XREF OUT: 0xFFF70FBB:sub_FFF70FBB
  FFF70C39  711600            add     #0, r1, r6
  FFF70C3C  280A              bge.b   loc_FFF70C46  ; XREF OUT: 0xFFF70C46:loc_FFF70C46
  FFF70C3E  FB120000A1C0      mov.l   #-3F5F0000h, r1
  FFF70C44  2E3B              bra.b   loc_FFF70C7F  ; XREF OUT: 0xFFF70C7F:loc_FFF70C7F
loc_FFF70C46:
  ; XREF IN: 0xFFF70C3C(Code_Near_Jump)
  FFF70C46  611A              cmp     #1, r10
  FFF70C48  2125              bne.b   loc_FFF70C6D  ; XREF OUT: 0xFFF70C6D:loc_FFF70C6D
  FFF70C4A  6118              cmp     #1, r8
  FFF70C4C  2121              bne.b   loc_FFF70C6D  ; XREF OUT: 0xFFF70C6D:loc_FFF70C6D
  FFF70C4E  EF91              mov.l   r9, r1
  FFF70C50  EF72              mov.l   r7, r2
  FFF70C52  05910100          bsr.a   sub_FFF70DE3  ; XREF OUT: 0xFFF70DE3:sub_FFF70DE3
  FFF70C56  711600            add     #0, r1, r6
  FFF70C59  280A              bge.b   loc_FFF70C63  ; XREF OUT: 0xFFF70C63:loc_FFF70C63
  FFF70C5B  FB120007A1C0      mov.l   #-3F5EF900h, r1
  FFF70C61  2E1E              bra.b   loc_FFF70C7F  ; XREF OUT: 0xFFF70C7F:loc_FFF70C7F
loc_FFF70C63:
  ; XREF IN: 0xFFF70C59(Code_Near_Jump)
  FFF70C63  FB52B12B0100      mov.l   #byte_12BB1, r5  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF70C69  6634              mov.l   #3, r4
  FFF70C6B  2E31              bra.b   loc_FFF70C9C  ; XREF OUT: 0xFFF70C9C:loc_FFF70C9C
loc_FFF70C6D:
  ; XREF IN: 0xFFF70C48(Code_Near_Jump), 0xFFF70C4C(Code_Near_Jump)
  FFF70C6D  EF91              mov.l   r9, r1
  FFF70C6F  EF72              mov.l   r7, r2
  FFF70C71  393300            bsr.w   sub_FFF70CA4  ; XREF OUT: 0xFFF70CA4:sub_FFF70CA4
  FFF70C74  711600            add     #0, r1, r6
  FFF70C77  2811              bge.b   loc_FFF70C88  ; XREF OUT: 0xFFF70C88:loc_FFF70C88
  FFF70C79  FB120011A1C0      mov.l   #-3F5EEF00h, r1
loc_FFF70C7F:
  ; XREF IN: 0xFFF70B56(Code_Near_Jump), 0xFFF70C29(Code_Near_Jump), 0xFFF70C44(Code_Near_Jump), 0xFFF70C61(Code_Near_Jump)
  FFF70C7F  05C6F5FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70C83  EF61              mov.l   r6, r1
  FFF70C85  3F6A05            rtsd    #14h, r6-r10
loc_FFF70C88:
  ; XREF IN: 0xFFF70C77(Code_Near_Jump)
  FFF70C88  FB52B12B0100      mov.l   #byte_12BB1, r5  ; XREF OUT: 0x00012BB1:byte_12BB1
  FFF70C8E  6624              mov.l   #2, r4
  FFF70C90  2E0C              bra.b   loc_FFF70C9C  ; XREF OUT: 0xFFF70C9C:loc_FFF70C9C
loc_FFF70C92:
  ; XREF IN: 0xFFF70BE3(Code_Near_Jump), 0xFFF70BF6(Code_Near_Jump)
  FFF70C92  05B3F5FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70C96  FB16F9            mov.l   #-7, r1
  FFF70C99  3F6A05            rtsd    #14h, r6-r10
loc_FFF70C9C:
  ; XREF IN: 0xFFF70C6B(Code_Near_Jump), 0xFFF70C90(Code_Near_Jump)
  FFF70C9C  FE0954            mov.b   r4, [r9, r5]
  FFF70C9F  6601              mov.l   #0, r1
  FFF70CA1  3F6A05            rtsd    #14h, r6-r10
