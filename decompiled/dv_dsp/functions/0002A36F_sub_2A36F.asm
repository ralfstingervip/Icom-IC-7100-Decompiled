; ============================================================================
; Function: sub_2A36F
; Address:  0x0002A36F - 0x0002A3E6 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0x00024C58 (sub_24BF4) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A2B8 (sub_2A2B8) [Code_Near_Call]
; ============================================================================

sub_2A36F:
  ; XREF IN: 0x00024C58(Code_Near_Call)
  0002A36F  5066              psh     T2
  0002A371  50D5              pshboth XAR5
  0002A373  50E5              pshboth XAR6
  0002A375  F79AFF5898        add     #-0A8h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002A37A  904E              mov     XSP, XAR6
  0002A37C  EC01CE            amar    *AR0, XAR4
  0002A37F  EC21DE            amar    *AR1, XAR5
  0002A382  2346              || mov T0, T2
  0002A384  043615            bcc     loc_2A39C, T2 <= #0  ; XREF OUT: 0x0002A39C:loc_2A39C
  0002A387  7C000196          sub     #1, T2, AR1
  0002A38B  B043              mov     *AR2+ << #16, AC0
  0002A38D  539E              || mov AR1, BRC0
  0002A38F  EC00BE            amar    IER0, XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  0002A392  4B83              || rptblocal loc_2A397  ; XREF OUT: 0x0002A397:loc_2A397
  0002A394  10053E            sfts    AC0, #-2
loc_2A397:
  ; XREF IN: 0x0002A392(Data_Informational)
  0002A397  8B45              mov     *AR2+ << #16, AC0
  0002A399  90EB08            || mov AC0, dbl(*AR3+)
loc_2A39C:
  ; XREF IN: 0x0002A384(Code_Near_Jump)
  0002A39C  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A39F  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002A3A2  EC81AE            amar    *AR4, XAR2
  0002A3A5  08FF10            call    sub_2A2B8  ; XREF OUT: 0x0002A2B8:sub_2A2B8
  0002A3A8  04362E            bcc     loc_2A3D9, T2 <= #0  ; XREF OUT: 0x0002A3D9:loc_2A3D9
  0002A3AB  7C000196          sub     #1, T2, AR1
  0002A3AF  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002A3B2  7AF1541A          mov     #-0EACh << #16, AC1
  0002A3B6  529E              mov     AR1, BRC0
  0002A3B8  763C5558          mov     #3C55h, T1
  0002A3BC  EC53BE            amar    *AR2(short(#1)), XAR3
  0002A3BF  109700            sftl    AC1, #0, AC2
  0002A3C2  3C24              mov     #2, T0
  0002A3C4  4A8E              rptblocal loc_2A3D4  ; XREF OUT: 0x0002A3D4:loc_2A3D4
  0002A3C6  D3670D            mpymu   *(AR3+T0), T1, AC0
  0002A3C9  100532            sfts    AC0, #-14
  0002A3CC  D24702            macm    *(AR2+T0), AC2, AC0
  0002A3CF  4793              || bset SATD
  0002A3D1  100502            sfts    AC0, #2
loc_2A3D4:
  ; XREF IN: 0x0002A3C4(Data_Informational)
  0002A3D4  E8A305            mov     rnd(hi(saturate(AC0))), *AR5+
  0002A3D7  4792              || bclr SATD
loc_2A3D9:
  ; XREF IN: 0x0002A3A8(Code_Near_Jump)
  0002A3D9  F79A00A898        add     #0A8h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002A3DE  50E4              popboth XAR6
  0002A3E0  50D4              popboth XAR5
  0002A3E2  5062              pop     T2
  0002A3E4  4804              ret
