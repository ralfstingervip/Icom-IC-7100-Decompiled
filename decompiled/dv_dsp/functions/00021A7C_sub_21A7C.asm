; ============================================================================
; Function: sub_21A7C
; Address:  0x00021A7C - 0x00021B63 (size=231 bytes, chunks=1)
; Callers (1):
;   <- 0x00022056 (sub_21FE4) [Code_Near_Call]
; Callees (6):
;   -> 0x0002824A (sub_2824A) [Code_Near_Call]
;   -> 0x000218BF (sub_218BF) [Code_Near_Call]
;   -> 0x00021918 (sub_21918) [Code_Near_Call]
;   -> 0x00028327 (sub_28327) [Code_Near_Call]
;   -> 0x00021995 (sub_21995) [Code_Near_Call]
;   -> 0x000219F2 (sub_219F2) [Code_Near_Call]
; ============================================================================

sub_21A7C:
  ; XREF IN: 0x00022056(Code_Near_Call)
  00021A7C  3876              psh     T3, T2
  00021A7E  50D5              pshboth XAR5
  00021A80  50E5              pshboth XAR6
  00021A82  50F5              pshboth XAR7
  00021A84  4EF0              aadd    #-10h, SP
  00021A86  2246              mov     T0, T2
  00021A88  225F              mov     T1, AR7
  00021A8A  EC01DE            amar    *AR0, XAR5
  00021A8D  23F4              || mov AR7, T0
  00021A8F  146080            aadd    T2, AR0
  00021A92  2764              || sub T2, T0
  00021A94  6C02824A          call    sub_2824A  ; XREF OUT: 0x0002824A:sub_2824A
  00021A98  22F5              mov     AR7, T1
  00021A9A  ECA18E            amar    *AR5, XAR0
  00021A9D  2564              || add T2, T0
  00021A9F  08FE1D            call    sub_218BF  ; XREF OUT: 0x000218BF:sub_218BF
  00021AA2  100910            mant    AC0, AC0
  00021AA5  3DF9              || mov #0Fh, AR1
  00021AA7  BC0C              mov     hi(AC0), ST0  ; XREF OUT: 0x0000000C:dword_C
  00021AA9  2559              || add T1, AR1
  00021AAB  C90E              mov     AR1, ST1  ; XREF OUT: 0x0000000E
  00021AAD  BC14              mov     hi(AC0), AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00021AAF  E61E00            mov     #0, TRN0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00021AB2  E61C00            mov     #0, T3  ; XREF OUT: 0x0000001C:word_1C
  00021AB5  E61A00            mov     #0, AC1G  ; XREF OUT: 0x0000001A:MMR_AC1G
  00021AB8  E61800            mov     #0, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00021ABB  C916              mov     AR1, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  00021ABD  3C17              mov     #1, T3
loc_21ABF:
  ; XREF IN: 0x00021B49(Code_Near_Jump)
  00021ABF  A50E              mov     ST1, T1  ; XREF OUT: 0x0000000E
  00021AC1  A40C              mov     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  00021AC3  23FA              || mov AR7, AR2
  00021AC5  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021AC8  2379              || mov T3, AR1
  00021ACA  08FE4B            call    sub_21918  ; XREF OUT: 0x00021918:sub_21918
  00021ACD  3C19              mov     #1, AR1
  00021ACF  124090            cmp     T0 == AR1, TC1
  00021AD2  046478            bcc     loc_21B4D, TC1  ; XREF OUT: 0x00021B4D:loc_21B4D
  00021AD5  A608              mov     ST3_55, T2  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021AD7  D80A96            sub     T2, @MMR_ST3_55+2, AR1  ; XREF OUT: 0x0000000A
  00021ADA  7B0001E9          add     #1, AR1, AR6
  00021ADE  3C29              mov     #2, AR1
  00021AE0  127490            cmp     T3 < AR1, TC1
  00021AE3  046423            bcc     loc_21B09, TC1  ; XREF OUT: 0x00021B09:loc_21B09
  00021AE6  ECA18E            amar    *AR5, XAR0
  00021AE9  146080            aadd    T2, AR0
  00021AEC  23E4              || mov AR6, T0
  00021AEE  6C02824A          call    sub_2824A  ; XREF OUT: 0x0002824A:sub_2824A
  00021AF2  22F5              mov     AR7, T1
  00021AF4  2446              add     T0, T2
  00021AF6  ECA18E            amar    *AR5, XAR0
  00021AF9  2364              || mov T2, T0
  00021AFB  08FDC1            call    sub_218BF  ; XREF OUT: 0x000218BF:sub_218BF
  00021AFE  100910            mant    AC0, AC0
  00021B01  3DF9              || mov #0Fh, AR1
  00021B03  2459              add     T1, AR1
  00021B05  C916              mov     AR1, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  00021B07  BC14              mov     hi(AC0), AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
loc_21B09:
  ; XREF IN: 0x00021AE3(Code_Near_Jump)
  00021B09  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021B0B  ECA18E            amar    *AR5, XAR0
  00021B0E  8D0688            sub     AR1, ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00021B11  189990            || aadd AR1, AR0
  00021B14  7B000149          add     #1, AR1, T0
  00021B18  6C028327          call    sub_28327  ; XREF OUT: 0x00028327:sub_28327
  00021B1C  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00021B1F  A108              mov     ST3_55, AC1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021B21  90D0              mov     XAR5, AC0
  00021B23  2410              add     AC1, AC0
  00021B25  23E4              || mov AR6, T0
  00021B27  9008              mov     AC0, XAR0
  00021B29  6C028327          call    sub_28327  ; XREF OUT: 0x00028327:sub_28327
  00021B2D  EC128E            amar    AC0H, XAR0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021B30  ED0018            mov     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00021B33  08FE5F            call    sub_21995  ; XREF OUT: 0x00021995:sub_21995
  00021B36  C410              mov     T0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00021B38  EC0C8E            amar    ST0, XAR0  ; XREF OUT: 0x0000000C:dword_C
  00021B3B  2374              || mov T3, T0
  00021B3D  08FEB2            call    sub_219F2  ; XREF OUT: 0x000219F2:sub_219F2
  00021B40  76001098          mov     #10h, AR1
  00021B44  4017              add     #1, T3
  00021B46  127490            cmp     T3 < AR1, TC1
  00021B49  6D64FF72          bcc     loc_21ABF, TC1  ; XREF OUT: 0x00021ABF:loc_21ABF
loc_21B4D:
  ; XREF IN: 0x00021AD2(Code_Near_Jump)
  00021B4D  B00C              mov     ST0 << #16, AC0  ; XREF OUT: 0x0000000C:dword_C
  00021B4F  A50E              mov     ST1, T1  ; XREF OUT: 0x0000000E
  00021B51  4255              sub     #5, T1
  00021B53  5C05              sfts    AC0, T1
  00021B55  4404              mov     hi(AC0), T0
  00021B57  4E10              aadd    #10h, SP
  00021B59  50F4              popboth XAR7
  00021B5B  50E4              popboth XAR6
  00021B5D  50D4              popboth XAR5
  00021B5F  3A76              pop     T3, T2
  00021B61  4804              ret
