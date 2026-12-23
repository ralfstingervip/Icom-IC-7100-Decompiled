; ============================================================================
; Function: sub_E24A
; Address:  0x0000E24A - 0x0000E2A6 (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E303 (sub_E2E5) [Code_Near_Call]
; Callees (1):
;   -> 0x0000E70B (sub_E70B) [Code_Near_Call]
; ============================================================================

sub_E24A:
  ; XREF IN: 0x0000E303(Code_Near_Call)
  0000E24A  5066              psh     T2
  0000E24C  50E5              pshboth XAR6
  0000E24E  F79AFF7D98        add     #-83h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0000E253  904E              mov     XSP, XAR6
  0000E255  EC31BE010000      amar    *(#word_20000), XAR3  ; XREF OUT: 0x00020000:word_20000
  0000E25B  EBCDB50080        mov     XAR3, dbl(*AR6(#80h))
  0000E260  3C06              mov     #0, T2
loc_E262:
  ; XREF IN: 0x0000E296(Code_Near_Jump)
  0000E262  9048              mov     XSP, XAR0
  0000E264  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E269  76008048          mov     #80h, T0
  0000E26D  6C00E70B          call    sub_E70B  ; XREF OUT: 0x0000E70B:sub_E70B
  0000E271  904B              mov     XSP, XAR3
  0000E273  4C7F              rpt     #7Fh
  0000E275  D66366            add     *AR3+, T2
  0000E278  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E27D  EC31BE040000      amar    *(#40000h), XAR3  ; XREF OUT: 0x00080000
  0000E283  7B008000          add     #80h, AC0
  0000E287  90B1              mov     XAR3, AC1
  0000E289  EBCD080080        mov     AC0, dbl(*AR6(#80h))
  0000E28E  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E293  120414            cmpu    AC0 < AC1, TC1
  0000E296  0464C9            bcc     loc_E262, TC1  ; XREF OUT: 0x0000E262:loc_E262
  0000E299  2264              mov     T2, T0
  0000E29B  F79A008398        add     #83h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0000E2A0  50E4              popboth XAR6
  0000E2A2  5062              pop     T2
  0000E2A4  4804              ret
