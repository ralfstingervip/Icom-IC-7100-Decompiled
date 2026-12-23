; ============================================================================
; Function: sub_FFF1A328
; Address:  0xFFF1A328 - 0xFFF1A3B6 (size=142 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1A3F6 (sub_FFF1A3B6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A4ED (sub_FFF1A4ED) [Code_Near_Call]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
; ============================================================================

sub_FFF1A328:
  ; XREF IN: 0xFFF1A3F6(Code_Near_Call)
  FFF1A328  6040              sub     #4, sp
  FFF1A32A  FB42EFAA0000      mov.l   #byte_AAEF, r4  ; XREF OUT: 0x0000AAEF:byte_AAEF
  FFF1A330  5845              movu.b  [r4], r5
  FFF1A332  F80400            mov.b   #0, 4+var_4[sp]
  FFF1A335  6105              cmp     #0, r5
  FFF1A337  2058              beq.b   loc_FFF1A38F  ; XREF OUT: 0xFFF1A38F:loc_FFF1A38F
  FFF1A339  FB52E4DA0000      mov.l   #byte_DAE4, r5  ; XREF OUT: 0x0000DAE4:byte_DAE4
  FFF1A33F  F456              btst    #6, [r5].b
  FFF1A341  FCDB52            scgeu.l r5
  FFF1A344  2146              bne.b   loc_FFF1A38A  ; XREF OUT: 0xFFF1A38A:loc_FFF1A38A
  FFF1A346  39A701            bsr.w   sub_FFF1A4ED  ; XREF OUT: 0xFFF1A4ED:sub_FFF1A4ED
  FFF1A349  6141              cmp     #4, r1
  FFF1A34B  213F              bne.b   loc_FFF1A38A  ; XREF OUT: 0xFFF1A38A:loc_FFF1A38A
  FFF1A34D  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A353  5A450402          movu.b  204h[r4], r5
  FFF1A357  6125              cmp     #2, r5
  FFF1A359  2931              blt.b   loc_FFF1A38A  ; XREF OUT: 0xFFF1A38A:loc_FFF1A38A
  FFF1A35B  754335            mov.l   #35h, r3 ; '5'
  FFF1A35E  FB12B9AA0000      mov.l   #byte_AAB9, r1  ; XREF OUT: 0x0000AAB9:byte_AAB9
  FFF1A364  FB2284AA0000      mov.l   #byte_AA84, r2  ; XREF OUT: 0x0000AA84:byte_AA84
  FFF1A36A  7F8F              smovf
  FFF1A36C  FB42EEAA0000      mov.l   #byte_AAEE, r4  ; XREF OUT: 0x0000AAEE:byte_AAEE
  FFF1A372  5845              movu.b  [r4], r5
  FFF1A374  6215              add     #1, r5
  FFF1A376  C345              mov.b   r5, [r4]
  FFF1A378  7FB8              clrpsw  i
loc_FFF1A37A:
  ; XREF IN: 0xFFF1A37F(Code_Near_Jump)
  FFF1A37A  FD6A05            mvfc    psw, r5
  FFF1A37D  7D05              btst    #10h, r5
  FFF1A37F  21FB              bne.b   loc_FFF1A37A  ; XREF OUT: 0xFFF1A37A:loc_FFF1A37A
  FFF1A381  6601              mov.l   #0, r1
  FFF1A383  393E01            bsr.w   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
  FFF1A386  7FA8              setpsw  i
  FFF1A388  2E2A              bra.b   loc_FFF1A3B2  ; XREF OUT: 0xFFF1A3B2:loc_FFF1A3B2
loc_FFF1A38A:
  ; XREF IN: 0xFFF1A344(Code_Near_Jump), 0xFFF1A34B(Code_Near_Jump), 0xFFF1A359(Code_Near_Jump)
  FFF1A38A  F80401            mov.b   #1, 4+var_4[sp]
  FFF1A38D  2E25              bra.b   loc_FFF1A3B2  ; XREF OUT: 0xFFF1A3B2:loc_FFF1A3B2
loc_FFF1A38F:
  ; XREF IN: 0xFFF1A337(Code_Near_Jump)
  FFF1A38F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1A395  F457              btst    #7, [r5].b
  FFF1A397  211B              bne.b   loc_FFF1A3B2  ; XREF OUT: 0xFFF1A3B2:loc_FFF1A3B2
  FFF1A399  FB12B9AA0000      mov.l   #byte_AAB9, r1  ; XREF OUT: 0x0000AAB9:byte_AAB9
  FFF1A39F  754335            mov.l   #35h, r3 ; '5'
  FFF1A3A2  6602              mov.l   #0, r2
  FFF1A3A4  7F88              sstr.b
  FFF1A3A6  FB42EEAA0000      mov.l   #byte_AAEE, r4  ; XREF OUT: 0x0000AAEE:byte_AAEE
  FFF1A3AC  5845              movu.b  [r4], r5
  FFF1A3AE  6215              add     #1, r5
  FFF1A3B0  C345              mov.b   r5, [r4]
loc_FFF1A3B2:
  ; XREF IN: 0xFFF1A388(Code_Near_Jump), 0xFFF1A38D(Code_Near_Jump), 0xFFF1A397(Code_Near_Jump)
  FFF1A3B2  5801              movu.b  4+var_4[sp], r1
  FFF1A3B4  6701              rtsd    #1
