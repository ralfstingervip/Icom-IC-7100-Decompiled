; ============================================================================
; Function: sub_29D3B
; Address:  0x00029D3B - 0x00029D9B (size=96 bytes, chunks=1)
; Callers (2):
;   <- 0x00021C1C (sub_21BC1) [Code_Near_Call]
;   <- 0x00021C61 (sub_21BC1) [Code_Near_Call]
; ============================================================================

sub_29D3B:
  ; XREF IN: 0x00021C1C(Code_Near_Call), 0x00021C61(Code_Near_Call)
  00029D3B  3C00              mov     #0, AC0
  00029D3D  043413            bcc     loc_29D53, T0 <= #0  ; XREF OUT: 0x00029D53:loc_29D53
  00029D40  7C0001A4          sub     #1, T0, AR2
  00029D44  52AE              mov     AR2, BRC0
  00029D46  EC01BE            amar    *AR0, XAR3
  00029D49  4B86              || rptblocal loc_29D51  ; XREF OUT: 0x00029D51:loc_29D51
  00029D4B  ED6328            mov     dbl(*AR3+), AC2
  00029D4E  10A539            sfts    AC2, #-7
loc_29D51:
  ; XREF IN: 0x00029D49(Data_Informational)
  00029D51  2420              add     AC2, AC0
loc_29D53:
  ; XREF IN: 0x00029D3D(Code_Near_Jump)
  00029D53  7A7FFF2A          mov     #7FFFh << #16, AC2
  00029D57  5341              || mov T0, hi(AC1)
  00029D59  1E7F50            mpyk    #7Fh, AC1
  00029D5C  7EFFFF22          or      #0FFFFh, AC2, AC2
  00029D60  A31698            mov     mmap(@AC1L), AC3  ; XREF OUT: 0x00000016:MMR_AC1L
  00029D63  2632              sub     AC3, AC2
  00029D65  10A539            sfts    AC2, #-7
  00029D68  120820            cmp     AC0 >= AC2, TC1
  00029D6B  04641A            bcc     loc_29D88, TC1  ; XREF OUT: 0x00029D88:loc_29D88
  00029D6E  3C00              mov     #0, AC0
  00029D70  65B4              bcc     loc_29D7D, T0 <= #0  ; XREF OUT: 0x00029D7D:loc_29D7D
  00029D72  7C0001A4          sub     #1, T0, AR2
  00029D76  52AC              mov     AR2, CSR
  00029D78  4800              rpt     CSR
  00029D7A  ED0300            add     dbl(*AR0+), AC0
loc_29D7D:
  ; XREF IN: 0x00029D70(Code_Near_Jump)
  00029D7D  104500            sfts    AC0, #0, AC1
  00029D80  101810            exp     AC1, T1
  00029D83  D821A5            sub     T1, *AR1, AR2
  00029D86  4A0B              b       loc_29D93  ; XREF OUT: 0x00029D93:loc_29D93
loc_29D88:
  ; XREF IN: 0x00029D6B(Code_Near_Jump)
  00029D88  104500            sfts    AC0, #0, AC1
  00029D8B  101810            exp     AC1, T1
  00029D8E  D821A5            sub     T1, *AR1, AR2
  00029D91  407A              add     #7, AR2
loc_29D93:
  ; XREF IN: 0x00029D86(Code_Near_Jump)
  00029D93  5C05              sfts    AC0, T1
  00029D95  4404              mov     hi(AC0), T0
  00029D97  CA21              mov     AR2, *AR1
  00029D99  4804              ret
