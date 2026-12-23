; ============================================================================
; Function: sub_FFF0FABC
; Address:  0xFFF0FABC - 0xFFF0FB06 (size=74 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F8BF (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF22578 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF3A5D0 (sub_FFF3A59C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF0FABC:
  ; XREF IN: 0xFFF0F8BF(Code_Near_Call), 0xFFF22578(Code_Near_Call), 0xFFF3A5D0(Code_Near_Call)
  FFF0FABC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0FAC2  595449            movu.b  49h[r5], r4
  FFF0FAC5  FD8645            shlr    #6, r4, r5
  FFF0FAC8  5B55              movu.b  r5, r5
  FFF0FACA  6115              cmp     #1, r5
  FFF0FACC  201E              beq.b   loc_FFF0FAEA  ; XREF OUT: 0xFFF0FAEA:loc_FFF0FAEA
  FFF0FACE  5B11              movu.b  r1, r1
  FFF0FAD0  6101              cmp     #0, r1
  FFF0FAD2  2018              beq.b   loc_FFF0FAEA  ; XREF OUT: 0xFFF0FAEA:loc_FFF0FAEA
  FFF0FAD4  66D1              mov.l   #0Dh, r1
  FFF0FAD6  FD78C4C000        tst     #0C0h, r4
  FFF0FADB  2128              bne.b   loc_FFF0FB03  ; XREF OUT: 0xFFF0FB03:loc_FFF0FB03
  FFF0FADD  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0FAE3  F456              btst    #6, [r5].b
  FFF0FAE5  FCDB10            sceq.l  r1
  FFF0FAE8  2E1B              bra.b   loc_FFF0FB03  ; XREF OUT: 0xFFF0FB03:loc_FFF0FB03
loc_FFF0FAEA:
  ; XREF IN: 0xFFF0FACC(Code_Near_Jump), 0xFFF0FAD2(Code_Near_Jump)
  FFF0FAEA  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0FAF0  B151              movu.b  4[r5], r1
  FFF0FAF2  64F1              and     #0Fh, r1
  FFF0FAF4  0585E9FF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0FAF8  FB4277C10000      mov.l   #byte_C177, r4  ; XREF OUT: 0x0000C177:byte_C177
  FFF0FAFE  FEC141            movu.b  [r1, r4], r1
  FFF0FB01  6221              add     #2, r1
loc_FFF0FB03:
  ; XREF IN: 0xFFF0FADB(Code_Near_Jump), 0xFFF0FAE8(Code_Near_Jump)
  FFF0FB03  5B11              movu.b  r1, r1
  FFF0FB05  02                rts
