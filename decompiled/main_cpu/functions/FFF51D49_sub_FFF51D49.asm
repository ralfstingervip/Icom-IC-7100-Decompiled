; ============================================================================
; Function: sub_FFF51D49
; Address:  0xFFF51D49 - 0xFFF51DE2 (size=153 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF509DB (sub_FFF509CB) [Code_Near_Jump]
;   <- 0xFFF50F39 (sub_FFF50F09) [Code_Near_Call]
;   <- 0xFFF50F63 (sub_FFF50F43) [Code_Near_Call]
;   <- 0xFFF51301 (sub_FFF512F7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF51ABD (sub_FFF51ABD) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
; ============================================================================

sub_FFF51D49:
  ; XREF IN: 0xFFF509DB(Code_Near_Jump), 0xFFF50F39(Code_Near_Call), 0xFFF50F63(Code_Near_Call), 0xFFF51301(Code_Near_Call)
  FFF51D49  6E6A              pushm   r6-r10
  FFF51D4B  3972FD            bsr.w   sub_FFF51ABD  ; XREF OUT: 0xFFF51ABD:sub_FFF51ABD
  FFF51D4E  664A              mov.l   #4, r10
  FFF51D50  FB7274090000      mov.l   #byte_974, r7  ; XREF OUT: 0x00000974:byte_974
  FFF51D56  FB62FC080000      mov.l   #byte_8FC, r6  ; XREF OUT: 0x000008FC:byte_8FC
  FFF51D5C  FB92680D0000      mov.l   #byte_D68, r9  ; XREF OUT: 0x00000D68:byte_D68
  FFF51D62  FB82440D0000      mov.l   #byte_D44, r8  ; XREF OUT: 0x00000D44:byte_D44
loc_FFF51D68:
  ; XREF IN: 0xFFF51D99(Code_Near_Jump)
  FFF51D68  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51D6E  5C91              movu.w  [r9], r1
  FFF51D70  5945EC            movu.b  0ECh[r4], r5
  FFF51D73  D361              mov.w   r1, [r6]
  FFF51D75  F87401            mov.b   #1, [r7]
  FFF51D78  6125              cmp     #2, r5
  FFF51D7A  2015              beq.b   loc_FFF51D8F  ; XREF OUT: 0xFFF51D8F:loc_FFF51D8F
  FFF51D7C  6135              cmp     #3, r5
  FFF51D7E  2011              beq.b   loc_FFF51D8F  ; XREF OUT: 0xFFF51D8F:loc_FFF51D8F
  FFF51D80  5885              movu.b  [r8], r5
  FFF51D82  6105              cmp     #0, r5
  FFF51D84  10                beq.s   loc_FFF51D8C  ; XREF OUT: 0xFFF51D8C:loc_FFF51D8C
  FFF51D85  05C86F00          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF51D89  6101              cmp     #0, r1
  FFF51D8B  1C                bne.s   loc_FFF51D8F  ; XREF OUT: 0xFFF51D8F:loc_FFF51D8F
loc_FFF51D8C:
  ; XREF IN: 0xFFF51D84(Code_Near_Jump)
  FFF51D8C  F87400            mov.b   #0, [r7]
loc_FFF51D8F:
  ; XREF IN: 0xFFF51D7A(Code_Near_Jump), 0xFFF51D7E(Code_Near_Jump), 0xFFF51D8B(Code_Near_Jump)
  FFF51D8F  6218              add     #1, r8
  FFF51D91  6229              add     #2, r9
  FFF51D93  6226              add     #2, r6
  FFF51D95  6217              add     #1, r7
  FFF51D97  601A              sub     #1, r10
  FFF51D99  21CF              bne.b   loc_FFF51D68  ; XREF OUT: 0xFFF51D68:loc_FFF51D68
  FFF51D9B  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF51DA1  FB22D40C0000      mov.l   #byte_CD4, r2  ; XREF OUT: 0x00000CD4:byte_CD4
  FFF51DA7  754340            mov.l   #40h, r3 ; '@'
  FFF51DAA  7F8F              smovf
  FFF51DAC  FB1244090000      mov.l   #byte_944, r1  ; XREF OUT: 0x00000944:byte_944
  FFF51DB2  FB22140D0000      mov.l   #byte_D14, r2  ; XREF OUT: 0x00000D14:byte_D14
  FFF51DB8  754320            mov.l   #20h, r3 ; ' '
  FFF51DBB  7F8F              smovf
  FFF51DBD  FB1264090000      mov.l   #byte_964, r1  ; XREF OUT: 0x00000964:byte_964
  FFF51DC3  FB22340D0000      mov.l   #byte_D34, r2  ; XREF OUT: 0x00000D34:byte_D34
  FFF51DC9  754310            mov.l   #10h, r3
  FFF51DCC  7F8F              smovf
  FFF51DCE  FB1278090000      mov.l   #byte_978, r1  ; XREF OUT: 0x00000978:byte_978
  FFF51DD4  FB22480D0000      mov.l   #byte_D48, r2  ; XREF OUT: 0x00000D48:byte_D48
  FFF51DDA  754320            mov.l   #20h, r3 ; ' '
  FFF51DDD  7F8F              smovf
  FFF51DDF  3F6A05            rtsd    #14h, r6-r10
