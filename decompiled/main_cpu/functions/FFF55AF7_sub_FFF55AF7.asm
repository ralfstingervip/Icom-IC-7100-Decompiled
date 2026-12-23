; ============================================================================
; Function: sub_FFF55AF7
; Address:  0xFFF55AF7 - 0xFFF55B61 (size=106 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55B65 (sub_FFF55B61) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF55E08 (sub_FFF55E08) [Code_Near_Call]
; ============================================================================

sub_FFF55AF7:
  ; XREF IN: 0xFFF55B65(Code_Near_Call)
  FFF55AF7  6E6B              pushm   r6-r11
  FFF55AF9  7100E0            add     #-20h, sp, sp
  FFF55AFC  664B              mov.l   #4, r11
  FFF55AFE  FB9278F20000      mov.l   #byte_F278, r9  ; XREF OUT: 0x0000F278:byte_F278
  FFF55B04  FB827CF20000      mov.l   #byte_F27C, r8  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF55B0A  FBA26CF20000      mov.l   #byte_F26C, r10  ; XREF OUT: 0x0000F26C:byte_F26C
  FFF55B10  FB6260F20000      mov.l   #byte_F260, r6  ; XREF OUT: 0x0000F260:byte_F260
  FFF55B16  FB7220F20000      mov.l   #byte_F220, r7  ; XREF OUT: 0x0000F220:byte_F220
loc_FFF55B1C:
  ; XREF IN: 0xFFF55B5C(Code_Near_Jump)
  FFF55B1C  5883              movu.b  [r8], r3
  FFF55B1E  7553FF            cmp     #-1, r3
  FFF55B21  202E              beq.b   loc_FFF55B4F  ; XREF OUT: 0xFFF55B4F:loc_FFF55B4F
  FFF55B23  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55B29  B05A              movu.b  1[r5], r2
  FFF55B2B  EF01              mov.l   sp, r1
  FFF55B2D  39DB02            bsr.w   sub_FFF55E08  ; XREF OUT: 0xFFF55E08:sub_FFF55E08
  FFF55B30  EF71              mov.l   r7, r1
  FFF55B32  71020E            add     #20h+var_12, sp, r2
  FFF55B35  754310            mov.l   #10h, r3
  FFF55B38  7F8F              smovf
  FFF55B3A  EF61              mov.l   r6, r1
  FFF55B3C  710208            add     #20h+var_18, sp, r2
  FFF55B3F  6633              mov.l   #3, r3
  FFF55B41  7F8F              smovf
  FFF55B43  EFA1              mov.l   r10, r1
  FFF55B45  71020B            add     #20h+var_15, sp, r2
  FFF55B48  6633              mov.l   #3, r3
  FFF55B4A  7F8F              smovf
  FFF55B4C  F89400            mov.b   #0, [r9]
loc_FFF55B4F:
  ; XREF IN: 0xFFF55B21(Code_Near_Jump)
  FFF55B4F  6218              add     #1, r8
  FFF55B51  717710            add     #10h, r7, r7
  FFF55B54  6236              add     #3, r6
  FFF55B56  623A              add     #3, r10
  FFF55B58  6219              add     #1, r9
  FFF55B5A  601B              sub     #1, r11
  FFF55B5C  21C0              bne.b   loc_FFF55B1C  ; XREF OUT: 0xFFF55B1C:loc_FFF55B1C
  FFF55B5E  3F6B0E            rtsd    #38h, r6-r11
