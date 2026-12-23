; ============================================================================
; Function: sub_FFF44368
; Address:  0xFFF44368 - 0xFFF4440A (size=162 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DCD (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F4A (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290AF (sub_FFF28FBC) [Code_Near_Call]
; Callees (19):
;   -> 0xFFF44327 (sub_FFF44327) [Code_Near_Call]
;   -> 0xFFF582CB (sub_FFF582CB) [Code_Near_Call]
;   -> 0xFFF468B8 (sub_FFF468B8) [Code_Near_Call]
;   -> 0xFFF4AFA7 (sub_FFF4AFA7) [Code_Near_Call]
;   -> 0xFFF4440A (sub_FFF4440A) [Code_Near_Call]
;   -> 0xFFF444B6 (sub_FFF444B6) [Code_Near_Call]
;   -> 0xFFF4E38A (sub_FFF4E38A) [Code_Near_Call]
;   -> 0xFFF4B6C2 (sub_FFF4B6C2) [Code_Near_Call]
;   -> 0xFFF46A6C (sub_FFF46A6C) [Code_Near_Call]
;   -> 0xFFF6D976 (sub_FFF6D976) [Code_Near_Call]
;   -> 0xFFF6DA17 (sub_FFF6DA17) [Code_Near_Call]
;   -> 0xFFF6DA20 (sub_FFF6DA20) [Code_Near_Call]
;   -> 0xFFF6DA2D (sub_FFF6DA2D) [Code_Near_Call]
;   -> 0xFFF6DA3A (sub_FFF6DA3A) [Code_Near_Call]
;   -> 0xFFF6DA47 (sub_FFF6DA47) [Code_Near_Call]
;   -> 0xFFF6DA54 (sub_FFF6DA54) [Code_Near_Call]
;   -> 0xFFF6DA5D (sub_FFF6DA5D) [Code_Near_Call]
;   -> 0xFFF6DA6A (sub_FFF6DA6A) [Code_Near_Call]
;   -> 0xFFF06F43 (sub_FFF06F43) [Code_Near_Jump]
; ============================================================================

sub_FFF44368:
  ; XREF IN: 0xFFF28DCD(Code_Near_Call), 0xFFF28F4A(Code_Near_Call), 0xFFF290AF(Code_Near_Call)
  FFF44368  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4436E  F452              btst    #2, [r5].b
  FFF44370  3A9900            beq.w   loc_FFF44409  ; XREF OUT: 0xFFF44409:loc_FFF44409
  FFF44373  F05A              bclr    #2, [r5].b
  FFF44375  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF4437B  39ACFF            bsr.w   sub_FFF44327  ; XREF OUT: 0xFFF44327:sub_FFF44327
  FFF4437E  054D3F01          bsr.a   sub_FFF582CB  ; XREF OUT: 0xFFF582CB:sub_FFF582CB
  FFF44382  05362500          bsr.a   sub_FFF468B8  ; XREF OUT: 0xFFF468B8:sub_FFF468B8
  FFF44386  FB42D4E90000      mov.l   #byte_E9D4, r4  ; XREF OUT: 0x0000E9D4:byte_E9D4
  FFF4438C  F84400            mov.b   #0, [r4]
  FFF4438F  05186C00          bsr.a   sub_FFF4AFA7  ; XREF OUT: 0xFFF4AFA7:sub_FFF4AFA7
  FFF44393  397700            bsr.w   sub_FFF4440A  ; XREF OUT: 0xFFF4440A:sub_FFF4440A
  FFF44396  392001            bsr.w   sub_FFF444B6  ; XREF OUT: 0xFFF444B6:sub_FFF444B6
  FFF44399  05F19F00          bsr.a   sub_FFF4E38A  ; XREF OUT: 0xFFF4E38A:sub_FFF4E38A
  FFF4439D  05257300          bsr.a   sub_FFF4B6C2  ; XREF OUT: 0xFFF4B6C2:sub_FFF4B6C2
  FFF443A1  05CB2600          bsr.a   sub_FFF46A6C  ; XREF OUT: 0xFFF46A6C:sub_FFF46A6C
  FFF443A5  FB52E7E90000      mov.l   #byte_E9E7, r5  ; XREF OUT: 0x0000E9E7:byte_E9E7
  FFF443AB  F05F              bclr    #7, [r5].b
  FFF443AD  05C99502          bsr.a   sub_FFF6D976  ; XREF OUT: 0xFFF6D976:sub_FFF6D976
  FFF443B1  FB52E4E90000      mov.l   #byte_E9E4, r5  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF443B7  5851              movu.b  [r5], r1
  FFF443B9  055E9602          bsr.a   sub_FFF6DA17  ; XREF OUT: 0xFFF6DA17:sub_FFF6DA17
  FFF443BD  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF443C3  055D9602          bsr.a   sub_FFF6DA20  ; XREF OUT: 0xFFF6DA20:sub_FFF6DA20
  FFF443C7  FB1200EA0000      mov.l   #byte_EA00, r1  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF443CD  05609602          bsr.a   sub_FFF6DA2D  ; XREF OUT: 0xFFF6DA2D:sub_FFF6DA2D
  FFF443D1  FB1208EA0000      mov.l   #byte_EA08, r1  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF443D7  05639602          bsr.a   sub_FFF6DA3A  ; XREF OUT: 0xFFF6DA3A:sub_FFF6DA3A
  FFF443DB  FB1210EA0000      mov.l   #byte_EA10, r1  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF443E1  05669602          bsr.a   sub_FFF6DA47  ; XREF OUT: 0xFFF6DA47:sub_FFF6DA47
  FFF443E5  FB52F4E90000      mov.l   #byte_E9F4, r5  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF443EB  AA59              mov.l   24h[r5], r1
  FFF443ED  05679602          bsr.a   sub_FFF6DA54  ; XREF OUT: 0xFFF6DA54:sub_FFF6DA54
  FFF443F1  FB121CEA0000      mov.l   #byte_EA1C, r1  ; XREF OUT: 0x0000EA1C:byte_EA1C
  FFF443F7  05669602          bsr.a   sub_FFF6DA5D  ; XREF OUT: 0xFFF6DA5D:sub_FFF6DA5D
  FFF443FB  FB121FEA0000      mov.l   #byte_EA1F, r1  ; XREF OUT: 0x0000EA1F:byte_EA1F
  FFF44401  05699602          bsr.a   sub_FFF6DA6A  ; XREF OUT: 0xFFF6DA6A:sub_FFF6DA6A
  FFF44405  043E2BFC          bra.a   sub_FFF06F43  ; XREF OUT: 0xFFF06F43:sub_FFF06F43
loc_FFF44409:
  ; XREF IN: 0xFFF44370(Code_Near_Jump)
  FFF44409  02                rts
