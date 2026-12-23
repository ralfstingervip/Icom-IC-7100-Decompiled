; ============================================================================
; Function: sub_118143EC
; Address:  0x118143EC - 0x118145E0 (size=500 bytes, chunks=1)
; Callers (1):
;   <- 0x11811F8C (dsp_init) [Code_Near_Call]
; ============================================================================

sub_118143EC:
  ; XREF IN: 0x11811F8C(Code_Near_Call)
  118143EC  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118143F0  AA890502                  MVK     .S2    0B13h, B4
  118143F4  EAF34102                  MVKH    .S2    83E70000h, B4
  118143F8  00200000                  NOP            2
  118143FC  76C20D02                  STW     .D1    B4, *A3(38h)
  11814400  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814404  2AF07802                  MVK     .S2    0FFFFF1E0h, B4
  11814408  6AD24A02                  MVKH    .S2    95A40000h, B4
  1181440C  00200000                  NOP            2
  11814410  76E20D02                  STW     .D1    B4, *A3(3Ch)
  11814414  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814418  2626                      MVK     .L1    1, A4
  1181441A  6E4C                      NOP            3
  1181441C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11814420  50908001                  ADDK    .S1    288, A3
  11814424  74020C02                  STW     .D1    A4, *A3
  11814428  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  1181442C  2A444402                  MVK     .S2    0FFFF8888h, B4
  11814430  6A444402                  MVKH    .S2    88880000h, B4
  11814434  00200000                  NOP            2
  11814438  50928001                  ADDK    .S1    292, A3
  1181443C  76020C02                  STW     .D1    B4, *A3
  11814440  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814444  2A444402                  MVK     .S2    0FFFF8888h, B4
  11814448  6A440402                  MVKH    .S2    8880000h, B4
  1181444C  00200000                  NOP            2
  11814450  50948001                  ADDK    .S1    296, A3
  11814454  76020C02                  STW     .D1    B4, *A3
  11814458  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  1181445C  58A30002                  MVK     .L1    0, A4
  11814460  00400000                  NOP            3
  11814464  50968001                  ADDK    .S1    300, A3
  11814468  74020C02                  STW     .D1    A4, *A3
  1181446C  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814470  00600000                  NOP            4
  11814474  50988001                  ADDK    .S1    304, A3
  11814478  74020C02                  STW     .D1    A4, *A3
  1181447C  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814480  2A404402                  MVK     .S2    0FFFF8880h, B4
  11814484  6A444402                  MVKH    .S2    88880000h, B4
  11814488  00200000                  NOP            2
  1181448C  509A8001                  ADDK    .S1    308, A3
  11814490  76020C02                  STW     .D1    B4, *A3
  11814494  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814498  2A444402                  MVK     .S2    0FFFF8888h, B4
  1181449C  6A444402                  MVKH    .S2    88880000h, B4
  118144A0  00200000                  NOP            2
  118144A4  509C8001                  ADDK    .S1    312, A3
  118144A8  76020C02                  STW     .D1    B4, *A3
  118144AC  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118144B0  2A440C02                  MVK     .S2    1888h, B4
  118144B4  EA880802                  MVKH    .S2    11110000h, B4
  118144B8  00200000                  NOP            2
  118144BC  509E8001                  ADDK    .S1    316, A3
  118144C0  76020C02                  STW     .D1    B4, *A3
  118144C4  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118144C8  2A111402                  MVK     .S2    2822h, B4
  118144CC  6A414402                  MVKH    .S2    88820000h, B4
  118144D0  00200000                  NOP            2
  118144D4  50A08001                  ADDK    .S1    320, A3
  118144D8  76020C02                  STW     .D1    B4, *A3
  118144DC  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118144E0  AA800802                  MVK     .S2    1101h, B4
  118144E4  EA000002                  MVKH    .S2    10000h, B4
  118144E8  00200000                  NOP            2
  118144EC  50A28001                  ADDK    .S1    324, A3
  118144F0  76020C02                  STW     .D1    B4, *A3
  118144F4  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118144F8  28880802                  MVK     .S1    1110h, A4
  118144FC  E8884002                  MVKH    .S1    81110000h, A4
  11814500  00200000                  NOP            2
  11814504  50A48001                  ADDK    .S1    328, A3
  11814508  74020C02                  STW     .D1    A4, *A3
  1181450C  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814510  2A444402                  MVK     .S2    0FFFF8888h, B4
  11814514  6A8C0802                  MVKH    .S2    11180000h, B4
  11814518  00200000                  NOP            2
  1181451C  50A68001                  ADDK    .S1    332, A3
  11814520  76020C02                  STW     .D1    B4, *A3
  11814524  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814528  2A884002                  MVK     .S2    0FFFF8110h, B4
  1181452C  6A8C4002                  MVKH    .S2    81180000h, B4
  11814530  00200000                  NOP            2
  11814534  50A88001                  ADDK    .S1    336, A3
  11814538  76020C02                  STW     .D1    B4, *A3
  1181453C  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814540  2A444402                  MVK     .S2    0FFFF8888h, B4
  11814544  6A844002                  MVKH    .S2    81080000h, B4
  11814548  00200000                  NOP            2
  1181454C  50AA8001                  ADDK    .S1    340, A3
  11814550  76020C02                  STW     .D1    B4, *A3
  11814554  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814558  A8880802                  MVK     .S1    1111h, A4
  1181455C  E8080002                  MVKH    .S1    110000h, A4
  11814560  00200000                  NOP            2
  11814564  50AC8001                  ADDK    .S1    344, A3
  11814568  74020C02                  STW     .D1    A4, *A3
  1181456C  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814570  5AA30002                  MVK     .L2    0, B4
  11814574  6A804002                  MVKH    .S2    81000000h, B4
  11814578  00200000                  NOP            2
  1181457C  50AE8001                  ADDK    .S1    348, A3
  11814580  76020C02                  STW     .D1    B4, *A3
  11814584  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11814588  A8884002                  MVK     .S1    0FFFF8111h, A4
  1181458C  E8880802                  MVKH    .S1    11110000h, A4
  11814590  00200000                  NOP            2
  11814594  50B08001                  ADDK    .S1    352, A3
  11814598  74020C02                  STW     .D1    A4, *A3
  1181459C  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118145A0  AAC00802                  MVK     .S2    1181h, B4
  118145A4  EA000002                  MVKH    .S2    10000h, B4
  118145A8  00200000                  NOP            2
  118145AC  50B28001                  ADDK    .S1    356, A3
  118145B0  76020C02                  STW     .D1    B4, *A3
  118145B4  6C538101                  LDW     .D2    *B14(54Ch), A3  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118145B8  28080802                  MVK     .S1    1010h, A4
  118145BC  E8080002                  MVKH    .S1    110000h, A4
  118145C0  00200000                  NOP            2
  118145C4  50B48001                  ADDK    .S1    360, A3
  118145C8  74020C02                  STW     .D1    A4, *A3
  118145CC  6E530102                  LDW     .D2    *B14(54Ch), B4  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118145D0  A726                      MVK     .L2    1, B5
  118145D2  6E4C                      NOP            3
  118145D4  52B60002                  ADDK    .S2    364, B4
  118145D8  5510                      STW     .D2    B5, *B4
  118145DA  EFA1                      BNOP    .S2    B3, 5
  118145DC  000000EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
