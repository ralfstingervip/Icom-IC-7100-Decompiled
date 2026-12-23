; ============================================================================
; Function: sub_FFF2283B
; Address:  0xFFF2283B - 0xFFF228E5 (size=170 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF22B57 (sub_FFF22B57) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF2ACDD (sub_FFF2ACDD) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF229E6 (sub_FFF229E6) [Code_Near_Call]
; ============================================================================

sub_FFF2283B:
  ; XREF IN: 0xFFF7F8EC(Data_Offset)
  FFF2283B  7EA6              push.l  r6
  FFF2283D  6040              sub     #4, sp
  FFF2283F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF22845  F457              btst    #7, [r5].b
  FFF22847  2019              beq.b   loc_FFF22860  ; XREF OUT: 0xFFF22860:loc_FFF22860
  FFF22849  3994AE            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF2284C  6151              cmp     #5, r1
  FFF2284E  2112              bne.b   loc_FFF22860  ; XREF OUT: 0xFFF22860:loc_FFF22860
  FFF22850  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF22856  F5564A            btst    #6, 4Ah[r5].b
  FFF22859  2173              bne.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
  FFF2285B  F5574A            btst    #7, 4Ah[r5].b
  FFF2285E  216E              bne.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
loc_FFF22860:
  ; XREF IN: 0xFFF22847(Code_Near_Jump), 0xFFF2284E(Code_Near_Jump)
  FFF22860  05684501          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF22864  6101              cmp     #0, r1
  FFF22866  2166              bne.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
  FFF22868  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF2286E  F5550B            btst    #5, 0Bh[r5].b
  FFF22871  215B              bne.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
  FFF22873  FB4203D60000      mov.l   #byte_D603, r4  ; XREF OUT: 0x0000D603:byte_D603
  FFF22879  B2C5              movu.b  0Ah[r4], r5
  FFF2287B  6135              cmp     #3, r5
  FFF2287D  2A4F              bgt.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
  FFF2287F  FB1207D60000      mov.l   #byte_D607, r1  ; XREF OUT: 0x0000D607:byte_D607
  FFF22885  39D202            bsr.w   sub_FFF22B57  ; XREF OUT: 0xFFF22B57:sub_FFF22B57
  FFF22888  FB2208D60000      mov.l   #byte_D608, r2  ; XREF OUT: 0x0000D608:byte_D608
  FFF2288E  EF01              mov.l   sp, r1
  FFF22890  6623              mov.l   #2, r3
  FFF22892  05C981FF          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF22896  EF01              mov.l   sp, r1
  FFF22898  05D380FF          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF2289C  EF16              mov.l   r1, r6
  FFF2289E  6111              cmp     #1, r1
  FFF228A0  292C              blt.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
  FFF228A2  75516D            cmp     #6Dh, r1 ; 'm'
  FFF228A5  2A27              bgt.b   loc_FFF228CC  ; XREF OUT: 0xFFF228CC:loc_FFF228CC
  FFF228A7  058DC001          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF228AB  0567C101          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF228AF  5B61              movu.b  r6, r1
  FFF228B1  052C8400          bsr.a   sub_FFF2ACDD  ; XREF OUT: 0xFFF2ACDD:sub_FFF2ACDD
  FFF228B5  39ACFD            bsr.w   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF228B8  FB22E528F2FF      mov.l   #sub_FFF228E5, r2  ; XREF OUT: 0xFFF228E5:sub_FFF228E5
  FFF228BE  6624              mov.l   #2, r4
  FFF228C0  754325            mov.l   #25h, r3 ; '%'
  FFF228C3  EF21              mov.l   r2, r1
  FFF228C5  398BC3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF228C8  6646              mov.l   #4, r6
  FFF228CA  2E16              bra.b   loc_FFF228E0  ; XREF OUT: 0xFFF228E0:loc_FFF228E0
loc_FFF228CC:
  ; XREF IN: 0xFFF22859(Code_Near_Jump), 0xFFF2285E(Code_Near_Jump), 0xFFF22866(Code_Near_Jump), 0xFFF22871(Code_Near_Jump), 0xFFF2287D(Code_Near_Jump), 0xFFF228A0(Code_Near_Jump), 0xFFF228A5(Code_Near_Jump)
  FFF228CC  391A01            bsr.w   sub_FFF229E6  ; XREF OUT: 0xFFF229E6:sub_FFF229E6
  FFF228CF  6602              mov.l   #0, r2
  FFF228D1  EF16              mov.l   r1, r6
  FFF228D3  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF228D9  6614              mov.l   #1, r4
  FFF228DB  EF23              mov.l   r2, r3
  FFF228DD  3973C3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF228E0:
  ; XREF IN: 0xFFF228CA(Code_Near_Jump)
  FFF228E0  EF61              mov.l   r6, r1
  FFF228E2  3F6602            rtsd    #8, r6-r6
