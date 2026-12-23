; ============================================================================
; Function: sub_FFF43AA4
; Address:  0xFFF43AA4 - 0xFFF43B75 (size=209 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC76 (sub_FFF4DC4D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43B75 (sub_FFF43B75) [Code_Near_Call]
; ============================================================================

sub_FFF43AA4:
  ; XREF IN: 0xFFF4DC76(Code_Near_Call)
  FFF43AA4  6605              mov.l   #0, r5
  FFF43AA6  FB4280DB0000      mov.l   #byte_DB80, r4  ; XREF OUT: 0x0000DB80:byte_DB80
  FFF43AAC  C345              mov.b   r5, [r4]
  FFF43AAE  FB4281DB0000      mov.l   #byte_DB81, r4  ; XREF OUT: 0x0000DB81:byte_DB81
  FFF43AB4  C345              mov.b   r5, [r4]
  FFF43AB6  FB4282DB0000      mov.l   #byte_DB82, r4  ; XREF OUT: 0x0000DB82:byte_DB82
  FFF43ABC  C345              mov.b   r5, [r4]
  FFF43ABE  FB1272DB0000      mov.l   #byte_DB72, r1  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF43AC4  66C3              mov.l   #0Ch, r3
  FFF43AC6  754220            mov.l   #20h, r2 ; ' '
  FFF43AC9  7F88              sstr.b
  FFF43ACB  FB1296DB0000      mov.l   #byte_DB96, r1  ; XREF OUT: 0x0000DB96:byte_DB96
  FFF43AD1  6683              mov.l   #8, r3
  FFF43AD3  754220            mov.l   #20h, r2 ; ' '
  FFF43AD6  7F88              sstr.b
  FFF43AD8  FB1286DB0000      mov.l   #byte_DB86, r1  ; XREF OUT: 0x0000DB86:byte_DB86
  FFF43ADE  6683              mov.l   #8, r3
  FFF43AE0  754220            mov.l   #20h, r2 ; ' '
  FFF43AE3  7F88              sstr.b
  FFF43AE5  FB128EDB0000      mov.l   #byte_DB8E, r1  ; XREF OUT: 0x0000DB8E:byte_DB8E
  FFF43AEB  6683              mov.l   #8, r3
  FFF43AED  754220            mov.l   #20h, r2 ; ' '
  FFF43AF0  7F88              sstr.b
  FFF43AF2  FB129EDB0000      mov.l   #byte_DB9E, r1  ; XREF OUT: 0x0000DB9E:byte_DB9E
  FFF43AF8  6683              mov.l   #8, r3
  FFF43AFA  754220            mov.l   #20h, r2 ; ' '
  FFF43AFD  7F88              sstr.b
  FFF43AFF  FB12A6DB0000      mov.l   #byte_DBA6, r1  ; XREF OUT: 0x0000DBA6:byte_DBA6
  FFF43B05  6683              mov.l   #8, r3
  FFF43B07  754220            mov.l   #20h, r2 ; ' '
  FFF43B0A  7F88              sstr.b
  FFF43B0C  FB12AEDB0000      mov.l   #byte_DBAE, r1  ; XREF OUT: 0x0000DBAE:byte_DBAE
  FFF43B12  6683              mov.l   #8, r3
  FFF43B14  754220            mov.l   #20h, r2 ; ' '
  FFF43B17  7F88              sstr.b
  FFF43B19  395C00            bsr.w   sub_FFF43B75  ; XREF OUT: 0xFFF43B75:sub_FFF43B75
  FFF43B1C  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF43B22  5845              movu.b  [r4], r5
  FFF43B24  75254B            and     #4Bh, r5 ; 'K'
  FFF43B27  C345              mov.b   r5, [r4]
  FFF43B29  FB42E3E90000      mov.l   #byte_E9E3, r4  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF43B2F  5845              movu.b  [r4], r5
  FFF43B31  7625F800          and     #0F8h, r5
  FFF43B35  C345              mov.b   r5, [r4]
  FFF43B37  FB4283DB0000      mov.l   #byte_DB83, r4  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF43B3D  5845              movu.b  [r4], r5
  FFF43B3F  6475              and     #7, r5
  FFF43B41  C345              mov.b   r5, [r4]
  FFF43B43  FB5284DB0000      mov.l   #byte_DB84, r5  ; XREF OUT: 0x0000DB84:byte_DB84
  FFF43B49  FB427FDB0000      mov.l   #byte_DB7F, r4  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF43B4F  F05F              bclr    #7, [r5].b
  FFF43B51  5845              movu.b  [r4], r5
  FFF43B53  75251F            and     #1Fh, r5
  FFF43B56  C345              mov.b   r5, [r4]
  FFF43B58  FB4285DB0000      mov.l   #byte_DB85, r4  ; XREF OUT: 0x0000DB85:byte_DB85
  FFF43B5E  FB52E7E90000      mov.l   #byte_E9E7, r5  ; XREF OUT: 0x0000E9E7:byte_E9E7
  FFF43B64  F84401            mov.b   #1, [r4]
  FFF43B67  FB42BEDB0000      mov.l   #byte_DBBE, r4  ; XREF OUT: 0x0000DBBE:byte_DBBE
  FFF43B6D  F057              bset    #7, [r5].b
  FFF43B6F  F84400            mov.b   #0, [r4]
  FFF43B72  F056              bset    #6, [r5].b
  FFF43B74  02                rts
