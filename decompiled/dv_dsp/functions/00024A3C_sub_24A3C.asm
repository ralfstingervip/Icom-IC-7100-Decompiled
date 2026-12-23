; ============================================================================
; Function: sub_24A3C
; Address:  0x00024A3C - 0x00024AA3 (size=103 bytes, chunks=1)
; Callers (3):
;   <- 0x00024AD8 (sub_24AA4) [Code_Near_Call]
;   <- 0x00024AF2 (sub_24AA4) [Code_Near_Call]
;   <- 0x00024B0D (sub_24AA4) [Code_Near_Call]
; Callees (1):
;   -> 0x000244D7 (sub_244D7) [Code_Near_Call]
; ============================================================================

sub_24A3C:
  ; XREF IN: 0x00024AD8(Code_Near_Call), 0x00024AF2(Code_Near_Call), 0x00024B0D(Code_Near_Call)
  00024A3C  5066              psh     T2
  00024A3E  50D5              pshboth XAR5
  00024A40  4EFF              aadd    #-1, SP
  00024A42  5250              mov     T1, hi(AC0)
  00024A44  7C000559          sub     #5, AR1, T1
  00024A48  5C05              sfts    AC0, T1
  00024A4A  4409              mov     hi(AC0), AR1
  00024A4C  EC01DE            amar    *AR0, XAR5
  00024A4F  13B890            || cmp AR3 >= AR1, TC1
  00024A52  AC08              mov     ST3_55, AR4  ; XREF OUT: 0x00000008:MMR_ST3_55
  00024A54  23C6              || mov AR4, T2
  00024A56  046440            bcc     loc_24A99, TC1  ; XREF OUT: 0x00024A99:loc_24A99
  00024A59  22A0              mov     AR2, AC0
  00024A5B  2640              sub     T0, AC0
  00024A5D  26C0              sub     AR4, AC0
  00024A5F  100510            sfts    AC0, #16
  00024A62  043034            bcc     loc_24A99, AC0 <= #0  ; XREF OUT: 0x00024A99:loc_24A99
  00024A65  76020098          mov     #200h, AR1
  00024A69  450A              || mov hi(AC0), AR2
  00024A6B  1298A0            cmp     AR1 >= AR2, TC1
  00024A6E  760200A8          mov     #200h, AR2
  00024A72  9EF4              xccpart !TC1
  00024A74  52A0              mov     AR2, hi(AC0)
  00024A76  4763              || bset FRCT
  00024A78  5808              mpy     T2, AC0
  00024A7A  100920            mant    AC0, AC0
  00024A7D  4662              bclr    FRCT
  00024A7F  7B000856          add     #8, T2, T1
  00024A83  4404              mov     hi(AC0), T0
  00024A85  3D38              || mov #3, AR0
  00024A87  6C0244D7          call    sub_244D7  ; XREF OUT: 0x000244D7:sub_244D7
  00024A8B  4663              bset    FRCT
  00024A8D  D3A104            mpym    *AR5, T0, AC0
  00024A90  4793              || bset SATD
  00024A92  100503            sfts    AC0, #3
  00024A95  BCA1              mov     hi(AC0), *AR5
  00024A97  4792              || bclr SATD
loc_24A99:
  ; XREF IN: 0x00024A56(Code_Near_Jump), 0x00024A62(Code_Near_Jump)
  00024A99  4662              bclr    FRCT
  00024A9B  4E01              aadd    #1, SP
  00024A9D  50D4              popboth XAR5
  00024A9F  5062              pop     T2
  00024AA1  4804              ret
