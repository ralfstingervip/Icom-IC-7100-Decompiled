; ============================================================================
; Function: sub_FFF02D76
; Address:  0xFFF02D76 - 0xFFF02E13 (size=157 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF39552 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF3955C (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39566 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39570 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF3957A (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39584 (sub_FFF3953F) [Code_Near_Call]
; ============================================================================

sub_FFF02D76:
  ; XREF IN: 0xFFF39552(Code_Near_Call), 0xFFF3955C(Code_Near_Call), 0xFFF39566(Code_Near_Call), 0xFFF39570(Code_Near_Call), 0xFFF3957A(Code_Near_Call), 0xFFF39584(Code_Near_Call)
  FFF02D76  6E25              pushm   r2-r5
  FFF02D78  7FB8              clrpsw  i
loc_FFF02D7A:
  ; XREF IN: 0xFFF02D7F(Code_Near_Jump)
  FFF02D7A  FD6A04            mvfc    psw, r4
  FFF02D7D  7D04              btst    #10h, r4
  FFF02D7F  21FB              bne.b   loc_FFF02D7A  ; XREF OUT: 0xFFF02D7A:loc_FFF02D7A
  FFF02D81  FB4E26C008        mov.l   #byte_8C026, r4  ; XREF OUT: 0x0008C026:byte_8C026
  FFF02D86  5845              movu.b  [r4], r5
  FFF02D88  FB2E06C008        mov.l   #byte_8C006, r2  ; XREF OUT: 0x0008C006:byte_8C006
  FFF02D8D  5823              movu.b  [r2], r3
  FFF02D8F  7A45              bclr    #4, r5
  FFF02D91  C345              mov.b   r5, [r4]
  FFF02D93  7843              bset    #4, r3
  FFF02D95  C323              mov.b   r3, [r2]
  FFF02D97  03                nop
  FFF02D98  03                nop
  FFF02D99  03                nop
  FFF02D9A  03                nop
  FFF02D9B  03                nop
  FFF02D9C  03                nop
  FFF02D9D  03                nop
  FFF02D9E  03                nop
  FFF02D9F  03                nop
  FFF02DA0  03                nop
  FFF02DA1  03                nop
  FFF02DA2  03                nop
  FFF02DA3  03                nop
  FFF02DA4  03                nop
  FFF02DA5  03                nop
  FFF02DA6  03                nop
  FFF02DA7  03                nop
  FFF02DA8  03                nop
  FFF02DA9  03                nop
  FFF02DAA  03                nop
  FFF02DAB  03                nop
  FFF02DAC  03                nop
  FFF02DAD  03                nop
  FFF02DAE  03                nop
  FFF02DAF  03                nop
  FFF02DB0  03                nop
  FFF02DB1  03                nop
  FFF02DB2  03                nop
  FFF02DB3  03                nop
  FFF02DB4  03                nop
  FFF02DB5  03                nop
  FFF02DB6  03                nop
  FFF02DB7  03                nop
  FFF02DB8  03                nop
  FFF02DB9  03                nop
  FFF02DBA  03                nop
  FFF02DBB  03                nop
  FFF02DBC  03                nop
  FFF02DBD  03                nop
  FFF02DBE  03                nop
  FFF02DBF  03                nop
  FFF02DC0  03                nop
  FFF02DC1  03                nop
  FFF02DC2  03                nop
  FFF02DC3  03                nop
  FFF02DC4  03                nop
  FFF02DC5  03                nop
  FFF02DC6  03                nop
  FFF02DC7  03                nop
  FFF02DC8  03                nop
  FFF02DC9  03                nop
  FFF02DCA  03                nop
  FFF02DCB  03                nop
  FFF02DCC  03                nop
  FFF02DCD  03                nop
  FFF02DCE  7835              bset    #3, r5
  FFF02DD0  C345              mov.b   r5, [r4]
  FFF02DD2  03                nop
  FFF02DD3  03                nop
  FFF02DD4  03                nop
  FFF02DD5  03                nop
  FFF02DD6  03                nop
  FFF02DD7  03                nop
  FFF02DD8  03                nop
  FFF02DD9  03                nop
  FFF02DDA  03                nop
  FFF02DDB  03                nop
  FFF02DDC  03                nop
  FFF02DDD  03                nop
  FFF02DDE  03                nop
  FFF02DDF  03                nop
  FFF02DE0  03                nop
  FFF02DE1  03                nop
  FFF02DE2  03                nop
  FFF02DE3  03                nop
  FFF02DE4  03                nop
  FFF02DE5  03                nop
  FFF02DE6  03                nop
  FFF02DE7  03                nop
  FFF02DE8  03                nop
  FFF02DE9  03                nop
  FFF02DEA  03                nop
  FFF02DEB  03                nop
  FFF02DEC  03                nop
  FFF02DED  03                nop
  FFF02DEE  03                nop
  FFF02DEF  03                nop
  FFF02DF0  03                nop
  FFF02DF1  03                nop
  FFF02DF2  03                nop
  FFF02DF3  03                nop
  FFF02DF4  03                nop
  FFF02DF5  03                nop
  FFF02DF6  03                nop
  FFF02DF7  03                nop
  FFF02DF8  03                nop
  FFF02DF9  03                nop
  FFF02DFA  03                nop
  FFF02DFB  03                nop
  FFF02DFC  03                nop
  FFF02DFD  03                nop
  FFF02DFE  03                nop
  FFF02DFF  03                nop
  FFF02E00  03                nop
  FFF02E01  03                nop
  FFF02E02  03                nop
  FFF02E03  03                nop
  FFF02E04  03                nop
  FFF02E05  03                nop
  FFF02E06  7A35              bclr    #3, r5
  FFF02E08  C345              mov.b   r5, [r4]
  FFF02E0A  7A43              bclr    #4, r3
  FFF02E0C  C323              mov.b   r3, [r2]
  FFF02E0E  7FA8              setpsw  i
  FFF02E10  6F25              popm    r2-r5
  FFF02E12  02                rts
