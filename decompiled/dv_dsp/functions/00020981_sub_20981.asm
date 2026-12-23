; ============================================================================
; Function: sub_20981
; Address:  0x00020981 - 0x00020A10 (size=143 bytes, chunks=1)
; Callers (1):
;   <- 0x00020C64 (sub_20B31) [Code_Near_Call]
; Callees (1):
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
; ============================================================================

sub_20981:
  ; XREF IN: 0x00020C64(Code_Near_Call)
  00020981  5066              psh     T2
  00020983  76400098          mov     #4000h, AR1
  00020987  2346              || mov T0, T2
  00020989  129850            cmp     AR1 >= T1, TC1
  0002098C  2284              mov     AR0, T0
  0002098E  4EFE              aadd    #-2, SP
  00020990  64E4              bcc     loc_2099B, TC1  ; XREF OUT: 0x0002099B:loc_2099B
  00020992  76D80098          mov     #-2800h, AR1
  00020996  129460            cmp     AR1 < T2, TC1
  00020999  63E4              bcc     loc_209A2, TC1  ; XREF OUT: 0x000209A2:loc_209A2
loc_2099B:
  ; XREF IN: 0x00020990(Code_Near_Jump)
  0002099B  124860            cmp     T0 >= T2, TC1
  0002099E  6464              bcc     loc_209A8, TC1  ; XREF OUT: 0x000209A8:loc_209A8
  000209A0  4A10              b       loc_209B2  ; XREF OUT: 0x000209B2:loc_209B2
loc_209A2:
  ; XREF IN: 0x00020999(Code_Near_Jump)
  000209A2  124460            cmp     T0 < T2, TC1
  000209A5  046423            bcc     loc_209CB, TC1  ; XREF OUT: 0x000209CB:loc_209CB
loc_209A8:
  ; XREF IN: 0x0002099E(Code_Near_Jump)
  000209A8  76200098          mov     #2000h, AR1
  000209AC  129850            cmp     AR1 >= T1, TC1
  000209AF  046458            bcc     loc_20A0A, TC1  ; XREF OUT: 0x00020A0A:loc_20A0A
loc_209B2:
  ; XREF IN: 0x000209A0(Code_Near_Jump)
  000209B2  7AA3D80A          mov     #-5C28h << #16, AC0
  000209B6  100700            sftl    AC0, #0
  000209B9  5808              mpy     T2, AC0
  000209BB  1A0010            or      #0, AC0, AC1
  000209BE  101820            exp     AC1, T2
  000209C1  7AFD700A          mov     #-290h << #16, AC0
  000209C5  5D49              || sfts AC0, T2, AC1
  000209C7  4A17              b       loc_209E2  ; XREF OUT: 0x000209E2:loc_209E2
  000209C9  3D15              || mov #1, T1
loc_209CB:
  ; XREF IN: 0x000209A5(Code_Near_Jump)
  000209CB  7ACCCC0A          mov     #-3334h << #16, AC0
  000209CF  100700            sftl    AC0, #0
  000209D2  5808              mpy     T2, AC0
  000209D4  1A0010            or      #0, AC0, AC1
  000209D7  101820            exp     AC1, T2
  000209DA  3C45              mov     #4, T1
  000209DC  7AE6660A          mov     #-199Ah << #16, AC0
  000209E0  5D49              || sfts AC0, T2, AC1
loc_209E2:
  ; XREF IN: 0x000209C7(Code_Near_Jump)
  000209E2  100700            sftl    AC0, #0
  000209E5  5800              mpy     T0, AC0
  000209E7  1A0020            or      #0, AC0, AC2
  000209EA  2765              || sub T2, T1
  000209EC  102820            exp     AC2, T2
  000209EF  4414              mov     hi(AC1), T0
  000209F1  3D79              || mov #7, AR1
  000209F3  2669              sub     T2, AR1
  000209F5  5D09              || sfts AC0, T2
  000209F7  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000209FA  4508              || mov hi(AC0), AR0
  000209FC  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020A00  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00020A02  4275              sub     #7, T1
  00020A04  5240              mov     T0, hi(AC0)
  00020A06  5C05              sfts    AC0, T1
  00020A08  4404              mov     hi(AC0), T0
loc_20A0A:
  ; XREF IN: 0x000209AF(Code_Near_Jump)
  00020A0A  4E02              aadd    #2, SP
  00020A0C  5062              pop     T2
  00020A0E  4804              ret
